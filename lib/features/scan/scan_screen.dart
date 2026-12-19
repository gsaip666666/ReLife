import 'dart:typed_data';

import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/component_visual.dart';
import '../../domain/models/electronics_specs.dart';
import '../../state/app_scope.dart';
import '../../state/app_state.dart';

class ScanScreen extends StatefulWidget {
  const ScanScreen({super.key});

  @override
  State<ScanScreen> createState() => _ScanScreenState();
}

class _ScanScreenState extends State<ScanScreen> {
  final _hintCtrl = TextEditingController();
  final _titleCtrl = TextEditingController();
  final Map<String, TextEditingController> _specCtrls = {};

  Uint8List? _photoBytes;
  String? _photoFileName;
  String? _uploadedStoragePath;
  ElectronicsCategoryType _category = ElectronicsCategoryType.chargersAdapters;
  String? _confidenceNote;
  bool _analyzing = false;
  bool _uploading = false;

  @override
  void initState() {
    super.initState();
    _syncSpecControllers();
  }

  @override
  void dispose() {
    _hintCtrl.dispose();
    _titleCtrl.dispose();
    for (final c in _specCtrls.values) {
      c.dispose();
    }
    super.dispose();
  }

  void _syncSpecControllers([Map<String, String>? prefill]) {
    final fields = ElectronicsSpecSchema.fieldsFor(_category);
    final keepKeys = fields.map((f) => f.key).toSet();
    _specCtrls.removeWhere((k, ctrl) {
      if (!keepKeys.contains(k)) {
        ctrl.dispose();
        return true;
      }
      return false;
    });
    for (final f in fields) {
      final ctrl = _specCtrls.putIfAbsent(
        f.key,
        () => TextEditingController(),
      );
      if (prefill != null && prefill.containsKey(f.key)) {
        ctrl.text = prefill[f.key]!;
      }
    }
  }

  Future<void> _captureOrUpload({required bool camera}) async {
    final state = AppScope.read(context);
    final media = camera
        ? await state.captureFromCamera()
        : await state.pickFromGallery();

    if (!mounted) return;
    if (media == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            camera
                ? 'Camera unavailable or cancelled. Upload from gallery instead.'
                : 'No image selected.',
          ),
        ),
      );
      return;
    }

    setState(() {
      _photoBytes = media.bytes;
      _photoFileName = media.label;
      _uploading = true;
    });

    try {
      final uploaded = await state.uploadComponentPhoto(media);
      if (mounted) {
        setState(() => _uploadedStoragePath = uploaded.storagePath);
      }
      await _runRecognition();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(state.formatError(e))),
        );
      }
    } finally {
      if (mounted) setState(() => _uploading = false);
    }
  }

  Future<void> _runRecognition() async {
    final state = AppScope.read(context);
    setState(() => _analyzing = true);
    try {
      final suggestion = await state.analyzeScan(
        fileName: _photoFileName ?? '',
        hintText: _hintCtrl.text,
      );
      if (!mounted) return;
      final detectedCat =
          ElectronicsCategoryType.fromKey(suggestion.suggestedCategoryKey);
      setState(() {
        _category = detectedCat;
        _titleCtrl.text = suggestion.suggestedTitle;
        _confidenceNote = suggestion.confidenceNote;
        _syncSpecControllers(suggestion.suggestedSpecs);
      });
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(state.formatError(e))),
        );
      }
    } finally {
      if (mounted) setState(() => _analyzing = false);
    }
  }

  void _continueToPost() {
    final state = AppScope.read(context);
    final specs = <String, String>{};
    for (final entry in _specCtrls.entries) {
      final v = entry.value.text.trim();
      if (v.isNotEmpty) specs[entry.key] = v;
    }

    state.handoffScanToPost(
      ScanDraftPayload(
        title: _titleCtrl.text.trim(),
        category: _category,
        specs: specs,
        imageBytes: _photoBytes,
        imageFileName: _photoFileName,
        uploadedStoragePath: _uploadedStoragePath,
      ),
    );
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final fields = ElectronicsSpecSchema.fieldsFor(_category);

    return Scaffold(
      appBar: AppBar(title: const Text('Scan Electronic Component')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(18, 8, 18, 28),
        children: [
          // Photo Capture Box
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(18),
              border: Border.all(color: AppColors.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ComponentVisual(
                  category: _category,
                  memoryBytes: _photoBytes,
                  height: 180,
                  borderRadius: 14,
                ),
                const SizedBox(height: 12),
                if (_uploading)
                  const Padding(
                    padding: EdgeInsets.only(bottom: 8),
                    child: LinearProgressIndicator(color: AppColors.primary),
                  ),
                Row(
                  children: [
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: _uploading
                            ? null
                            : () => _captureOrUpload(camera: true),
                        icon: const Icon(Icons.camera_alt_outlined, size: 18),
                        label: const Text('Capture Photo'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _uploading
                            ? null
                            : () => _captureOrUpload(camera: false),
                        icon: const Icon(Icons.photo_library_outlined, size: 18),
                        label: const Text('Upload Photo'),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),

          // Printed Label / Model Number Spec Parser
          Text(
            'Label / Part Number Recognition',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 4),
          Text(
            'Enter printed markings from the label (e.g., "19V 3.42A 65W USB-C charger" or "8GB DDR4 3200MHz SO-DIMM") to auto-extract structured specs.',
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _hintCtrl,
                  decoration: const InputDecoration(
                    hintText: 'e.g. 12V 5A 60W SMPS power supply',
                  ),
                ),
              ),
              const SizedBox(width: 8),
              FilledButton(
                onPressed: _analyzing ? null : _runRecognition,
                child: _analyzing
                    ? const SizedBox(
                        width: 16,
                        height: 16,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Text('Identify'),
              ),
            ],
          ),

          if (_confidenceNote != null) ...[
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.primarySoft,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Row(
                children: [
                  const Icon(
                    Icons.auto_awesome_outlined,
                    size: 18,
                    color: AppColors.primary,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      _confidenceNote!,
                      style: const TextStyle(
                        fontSize: 12.5,
                        fontWeight: FontWeight.w600,
                        color: AppColors.navy,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
          const SizedBox(height: 16),

          // Review & Correct Extracted Information
          Text(
            'Review & Correct Specifications',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 10),
          TextField(
            controller: _titleCtrl,
            decoration: const InputDecoration(
              labelText: 'Component Name',
              hintText: 'e.g. 8 GB DDR4 3200 MHz SO-DIMM RAM',
            ),
          ),
          const SizedBox(height: 10),
          DropdownButtonFormField<ElectronicsCategoryType>(
            initialValue: _category,
            decoration: const InputDecoration(
              labelText: 'Electronics Category',
            ),
            items: ElectronicsCategoryType.values
                .map(
                  (c) => DropdownMenuItem(value: c, child: Text(c.label)),
                )
                .toList(),
            onChanged: (v) {
              if (v != null) {
                setState(() {
                  _category = v;
                  _syncSpecControllers();
                });
              }
            },
          ),
          const SizedBox(height: 12),
          for (final field in fields)
            Padding(
              padding: const EdgeInsets.only(bottom: 10),
              child: TextField(
                controller: _specCtrls[field.key],
                keyboardType: field.isNumeric
                    ? const TextInputType.numberWithOptions(decimal: true)
                    : TextInputType.text,
                decoration: InputDecoration(
                  labelText: field.unit != null
                      ? '${field.label} (${field.unit})'
                      : field.label,
                  hintText: field.hint,
                ),
              ),
            ),

          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: _continueToPost,
              icon: const Icon(Icons.arrow_forward_rounded),
              label: const Text('Review & Publish Listing'),
            ),
          ),
        ],
      ),
    );
  }
}
