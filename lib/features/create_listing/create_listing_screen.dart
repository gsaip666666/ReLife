import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:relife_backend_client/relife_backend_client.dart';

import '../../core/theme/app_colors.dart';
import '../../core/widgets/component_visual.dart';
import '../../core/widgets/location_picker_sheet.dart';
import '../../domain/models/electronics_specs.dart';
import '../../domain/models/geo_location.dart';
import '../../state/app_scope.dart';
import '../component_detail/component_detail_screen.dart';
import '../scan/scan_screen.dart';

class CreateListingScreen extends StatefulWidget {
  const CreateListingScreen({super.key});

  @override
  State<CreateListingScreen> createState() => _CreateListingScreenState();
}

class _CreateListingScreenState extends State<CreateListingScreen> {
  final _formKey = GlobalKey<FormState>();
  final _titleCtrl = TextEditingController();
  final _descCtrl = TextEditingController();
  final _qtyCtrl = TextEditingController(text: '1');
  final _unitCtrl = TextEditingController(text: 'pcs');
  final _priceCtrl = TextEditingController();
  final _tagsCtrl = TextEditingController();
  final _pickupCtrl = TextEditingController();
  final Map<String, TextEditingController> _specCtrls = {};

  String _listingType = 'offering';
  ElectronicsCategoryType _category = ElectronicsCategoryType.memoryStorage;
  ListingConditionType _condition = ListingConditionType.goodWorking;
  PricingMode _pricingMode = PricingMode.free;
  GeoLocation? _selectedLocation;

  final List<Uint8List> _localPhotos = [];
  final List<String> _uploadedPaths = [];
  bool _uploadingPhoto = false;
  bool _submitting = false;

  @override
  void initState() {
    super.initState();
    _syncSpecControllers();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final state = AppScope.of(context);
    final scanDraft = state.consumeScanDraft();
    if (scanDraft != null) {
      _listingType = 'offering';
      _titleCtrl.text = scanDraft.title;
      _category = scanDraft.category;
      _syncSpecControllers(scanDraft.specs);
      if (scanDraft.imageBytes != null) {
        _localPhotos
          ..clear()
          ..add(scanDraft.imageBytes!);
      }
      if (scanDraft.uploadedStoragePath != null) {
        _uploadedPaths
          ..clear()
          ..add(scanDraft.uploadedStoragePath!);
      }
    } else if (_titleCtrl.text.isEmpty) {
      _listingType = state.postDefaultType;
    }
  }

  @override
  void dispose() {
    _titleCtrl.dispose();
    _descCtrl.dispose();
    _qtyCtrl.dispose();
    _unitCtrl.dispose();
    _priceCtrl.dispose();
    _tagsCtrl.dispose();
    _pickupCtrl.dispose();
    for (final c in _specCtrls.values) {
      c.dispose();
    }
    super.dispose();
  }

  void _syncSpecControllers([Map<String, String>? prefill]) {
    final fields = ElectronicsSpecSchema.fieldsFor(_category);
    final keep = fields.map((f) => f.key).toSet();
    _specCtrls.removeWhere((k, ctrl) {
      if (!keep.contains(k)) {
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

  Future<void> _addPhoto({required bool camera}) async {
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
                : 'No photo selected.',
          ),
        ),
      );
      return;
    }

    setState(() => _uploadingPhoto = true);
    try {
      final result = await state.uploadComponentPhoto(media);
      if (!mounted) return;
      setState(() {
        _localPhotos.add(media.bytes);
        _uploadedPaths.add(result.storagePath);
      });
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Photo uploaded to persistent storage')),
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(state.formatError(e))),
        );
      }
    } finally {
      if (mounted) setState(() => _uploadingPhoto = false);
    }
  }

  Future<void> _submit() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() => _submitting = true);
    final state = AppScope.read(context);

    try {
      final fields = ElectronicsSpecSchema.fieldsFor(_category);
      final specInputs = <SpecInputDto>[];
      for (final f in fields) {
        final raw = _specCtrls[f.key]?.text.trim() ?? '';
        if (raw.isEmpty) continue;
        specInputs.add(
          SpecInputDto(
            specKey: f.key,
            specLabel: f.label,
            specValue: raw,
            numericValue: f.isNumeric ? double.tryParse(raw) : null,
            unit: f.unit,
          ),
        );
      }

      final created = await state.createListing(
        listingType: _listingType,
        title: _titleCtrl.text,
        description: _descCtrl.text,
        category: _category,
        condition: _condition,
        quantity: int.tryParse(_qtyCtrl.text.trim()) ?? 1,
        unit: _unitCtrl.text.trim(),
        pricingMode: _pricingMode,
        priceInr: _pricingMode == PricingMode.free
            ? 0
            : (int.tryParse(_priceCtrl.text.trim()) ?? 0),
        location: _selectedLocation ?? state.activeLocation,
        pickupNotes: _pickupCtrl.text,
        tagsCsv: _tagsCtrl.text,
        specs: specInputs,
        photoStoragePaths: List<String>.from(_uploadedPaths),
      );

      if (!mounted) return;
      _resetForm();

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Published "${created.listing.title}" to PostgreSQL'),
          action: SnackBarAction(
            label: 'View',
            textColor: const Color(0xFF7BE0EE),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) =>
                      ComponentDetailScreen(listingId: created.listing.id!),
                ),
              );
            },
          ),
        ),
      );
      Navigator.of(context).push(
        MaterialPageRoute(
          builder: (_) =>
              ComponentDetailScreen(listingId: created.listing.id!),
        ),
      );
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(state.formatError(e))),
        );
      }
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  void _resetForm() {
    _titleCtrl.clear();
    _descCtrl.clear();
    _qtyCtrl.text = '1';
    _unitCtrl.text = 'pcs';
    _priceCtrl.clear();
    _tagsCtrl.clear();
    _pickupCtrl.clear();
    for (final c in _specCtrls.values) {
      c.clear();
    }
    setState(() {
      _localPhotos.clear();
      _uploadedPaths.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = AppScope.of(context);
    final activeLoc = _selectedLocation ?? state.activeLocation;
    final specFields = ElectronicsSpecSchema.fieldsFor(_category);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Post Electronic Component'),
        actions: [
          TextButton.icon(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const ScanScreen()),
              );
            },
            icon: const Icon(Icons.photo_camera_outlined, size: 18),
            label: const Text('Scan'),
          ),
        ],
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 8, 18, 32),
          children: [
            // Offering vs Looking For
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: AppColors.surfaceMuted,
                borderRadius: BorderRadius.circular(14),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: _ModeButton(
                      label: 'Offering a Component',
                      selected: _listingType == 'offering',
                      onTap: () => setState(() => _listingType = 'offering'),
                    ),
                  ),
                  Expanded(
                    child: _ModeButton(
                      label: 'Looking For Part',
                      selected: _listingType == 'requesting',
                      onTap: () => setState(() => _listingType = 'requesting'),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Persistent Photo Upload Section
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
                  Row(
                    children: [
                      const Icon(
                        Icons.photo_camera_outlined,
                        size: 18,
                        color: AppColors.primary,
                      ),
                      const SizedBox(width: 8),
                      Text(
                        'Component Photographs (${_localPhotos.length})',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      const Spacer(),
                      if (_localPhotos.isNotEmpty)
                        TextButton(
                          onPressed: () => setState(() {
                            _localPhotos.clear();
                            _uploadedPaths.clear();
                          }),
                          child: const Text('Clear'),
                        ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  ComponentVisual(
                    category: _category,
                    memoryBytes:
                        _localPhotos.isNotEmpty ? _localPhotos.first : null,
                    height: 150,
                    borderRadius: 14,
                  ),
                  if (_uploadingPhoto) ...[
                    const SizedBox(height: 8),
                    const LinearProgressIndicator(color: AppColors.primary),
                  ],
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: FilledButton.icon(
                          onPressed: _uploadingPhoto
                              ? null
                              : () => _addPhoto(camera: true),
                          icon: const Icon(Icons.camera_alt_outlined, size: 18),
                          label: const Text('Camera'),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _uploadingPhoto
                              ? null
                              : () => _addPhoto(camera: false),
                          icon: const Icon(
                            Icons.photo_library_outlined,
                            size: 18,
                          ),
                          label: const Text('Gallery'),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),

            // Title & Description
            TextFormField(
              controller: _titleCtrl,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(
                labelText: _listingType == 'offering'
                    ? 'Component Name'
                    : 'Component You Need',
                hintText: 'e.g. 12V 5A Switching Power Supply / 8 GB DDR4 RAM',
              ),
              validator: (v) => (v == null || v.trim().length < 3)
                  ? 'Enter at least 3 characters'
                  : null,
            ),
            const SizedBox(height: 12),

            // Electronics-Only Category Picker
            DropdownButtonFormField<ElectronicsCategoryType>(
              initialValue: _category,
              decoration: const InputDecoration(
                labelText: 'Electronics Category',
                prefixIcon: Icon(Icons.category_outlined),
              ),
              items: ElectronicsCategoryType.values
                  .map(
                    (c) => DropdownMenuItem(
                      value: c,
                      child: Text(c.label),
                    ),
                  )
                  .toList(),
              onChanged: (val) {
                if (val != null) {
                  setState(() {
                    _category = val;
                    _syncSpecControllers();
                  });
                }
              },
            ),
            const SizedBox(height: 14),

            // Structured Dynamic Technical Specifications
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: AppColors.cyanSoft,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: AppColors.primary.withAlpha(65)),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(_category.icon, size: 18, color: AppColors.primary),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          '${_category.shortLabel} Technical Specifications',
                          style: const TextStyle(
                            fontSize: 13.5,
                            fontWeight: FontWeight.w800,
                            color: AppColors.navy,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Stored as structured database fields for accurate electrical compatibility matching.',
                    style: TextStyle(
                      fontSize: 11.5,
                      color: AppColors.inkSecondary,
                    ),
                  ),
                  const SizedBox(height: 12),
                  for (final field in specFields) ...[
                    TextFormField(
                      controller: _specCtrls[field.key],
                      keyboardType: field.isNumeric
                          ? const TextInputType.numberWithOptions(decimal: true)
                          : TextInputType.text,
                      decoration: InputDecoration(
                        labelText: field.unit != null
                            ? '${field.label} (${field.unit})'
                            : field.label,
                        hintText: field.hint,
                        fillColor: Colors.white,
                        isDense: true,
                      ),
                    ),
                    if (field.options.isNotEmpty) ...[
                      const SizedBox(height: 6),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: field.options.map((opt) {
                          final selected =
                              _specCtrls[field.key]?.text.trim() == opt;
                          return ChoiceChip(
                            label: Text(
                              field.unit != null ? '$opt ${field.unit}' : opt,
                              style: const TextStyle(fontSize: 11.5),
                            ),
                            selected: selected,
                            onSelected: (val) => setState(() {
                              _specCtrls[field.key]!.text = val ? opt : '';
                            }),
                          );
                        }).toList(),
                      ),
                    ],
                    const SizedBox(height: 10),
                  ],
                ],
              ),
            ),
            const SizedBox(height: 14),

            // Condition
            Text('Condition', style: Theme.of(context).textTheme.titleMedium),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: ListingConditionType.values
                  .map(
                    (c) => ChoiceChip(
                      label: Text(c.label),
                      selected: _condition == c,
                      onSelected: (_) => setState(() => _condition = c),
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 14),

            // Quantity & Unit
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _qtyCtrl,
                    keyboardType: TextInputType.number,
                    decoration: const InputDecoration(labelText: 'Quantity'),
                    validator: (v) =>
                        (int.tryParse(v ?? '') ?? 0) < 1 ? 'Min 1' : null,
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: TextFormField(
                    controller: _unitCtrl,
                    decoration: const InputDecoration(
                      labelText: 'Unit',
                      hintText: 'pcs / modules / fans',
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),

            // Pricing System (INR)
            Text(
              'Pricing (INR)',
              style: Theme.of(context).textTheme.titleMedium,
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: PricingMode.values
                  .map(
                    (m) => ChoiceChip(
                      label: Text(m.label),
                      selected: _pricingMode == m,
                      onSelected: (_) => setState(() => _pricingMode = m),
                    ),
                  )
                  .toList(),
            ),
            if (_pricingMode != PricingMode.free) ...[
              const SizedBox(height: 10),
              TextFormField(
                controller: _priceCtrl,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: _pricingMode == PricingMode.negotiable
                      ? 'Expected Price in INR (Negotiable)'
                      : 'Fixed Price in INR',
                  prefixText: '₹ ',
                ),
                validator: (v) {
                  if (_pricingMode == PricingMode.free) return null;
                  final parsed = int.tryParse((v ?? '').trim());
                  if (parsed == null || parsed <= 0) {
                    return 'Enter a valid price in INR';
                  }
                  return null;
                },
              ),
            ],
            const SizedBox(height: 14),

            TextFormField(
              controller: _descCtrl,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'Description & Testing Notes',
                hintText:
                    'How was it tested, what device was it recovered from, any notes...',
              ),
              validator: (v) => (v == null || v.trim().length < 8)
                  ? 'Please enter at least 8 characters'
                  : null,
            ),
            const SizedBox(height: 12),

            TextFormField(
              controller: _tagsCtrl,
              decoration: const InputDecoration(
                labelText: 'Tags (comma-separated)',
                hintText: 'e.g. DDR4, 3200MHz, Laptop, Tested',
              ),
            ),
            const SizedBox(height: 12),

            // Location selector
            InkWell(
              onTap: () async {
                final picked = await showLocationPickerSheet(
                  context,
                  updateGlobalLocation: false,
                );
                if (picked != null) {
                  setState(() => _selectedLocation = picked);
                }
              },
              borderRadius: BorderRadius.circular(14),
              child: Container(
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.surfaceSubtle,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.border),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.location_on_outlined,
                      color: AppColors.primary,
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Approximate Area (Exact address stays private)',
                            style: TextStyle(
                              fontSize: 11.5,
                              color: AppColors.inkMuted,
                            ),
                          ),
                          Text(
                            activeLoc.displayLabel,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w700,
                              color: AppColors.navy,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Text(
                      'Change',
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w700,
                        color: AppColors.primary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),

            TextFormField(
              controller: _pickupCtrl,
              decoration: const InputDecoration(
                labelText: 'Pickup / Coordination Notes',
                hintText: 'e.g. Weekday evenings near metro station',
              ),
            ),
            const SizedBox(height: 22),

            SizedBox(
              width: double.infinity,
              child: FilledButton.icon(
                onPressed: _submitting ? null : _submit,
                icon: _submitting
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: Colors.white,
                        ),
                      )
                    : const Icon(Icons.publish_rounded),
                label: Text(
                  _listingType == 'offering'
                      ? 'Publish Electronic Component'
                      : 'Post Component Request',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ModeButton extends StatelessWidget {
  const _ModeButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 160),
        padding: const EdgeInsets.symmetric(vertical: 11),
        decoration: BoxDecoration(
          color: selected ? AppColors.primary : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(
          child: Text(
            label,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w700,
              color: selected ? Colors.white : AppColors.inkSecondary,
            ),
          ),
        ),
      ),
    );
  }
}
