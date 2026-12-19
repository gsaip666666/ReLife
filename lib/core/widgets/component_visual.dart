import 'dart:typed_data';

import 'package:flutter/material.dart';

import '../../domain/models/electronics_specs.dart';
import '../../state/app_scope.dart';
import '../theme/app_colors.dart';

/// Displays component photographs in priority order:
/// 1. Local in-memory captured/uploaded bytes ([memoryBytes])
/// 2. Persistently stored Serverpod photograph ([storagePath])
/// 3. Studio electronics category photograph bundled in `assets/images/components/`
class ComponentVisual extends StatefulWidget {
  const ComponentVisual({
    super.key,
    required this.category,
    this.memoryBytes,
    this.storagePath,
    this.height = 96,
    this.width,
    this.borderRadius = 14,
    this.compact = false,
    this.fit,
  });

  final ElectronicsCategoryType category;
  final Uint8List? memoryBytes;
  final String? storagePath;
  final double height;
  final double? width;
  final double borderRadius;
  final bool compact;
  final BoxFit? fit;

  @override
  State<ComponentVisual> createState() => _ComponentVisualState();
}

class _ComponentVisualState extends State<ComponentVisual> {
  Uint8List? _remoteBytes;
  String? _loadedPath;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _maybeLoadRemote();
  }

  @override
  void didUpdateWidget(covariant ComponentVisual oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.storagePath != widget.storagePath) {
      _remoteBytes = null;
      _loadedPath = null;
      _maybeLoadRemote();
    }
  }

  Future<void> _maybeLoadRemote() async {
    final path = widget.storagePath;
    if (widget.memoryBytes != null || path == null || path.isEmpty) return;
    if (_loadedPath == path) return;
    _loadedPath = path;
    final state = AppScope.read(context);
    final bytes = await state.fetchPhotoBytes(path);
    if (mounted && _loadedPath == path && bytes != null) {
      setState(() => _remoteBytes = bytes);
    }
  }

  @override
  Widget build(BuildContext context) {
    final bytes = widget.memoryBytes ?? _remoteBytes;
    final effectiveFit =
        widget.fit ?? (widget.compact ? BoxFit.cover : BoxFit.contain);

    if (bytes != null && bytes.isNotEmpty) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(widget.borderRadius),
        child: Container(
          height: widget.height,
          width: widget.width ?? double.infinity,
          color: const Color(0xFFF2F7FA),
          child: Image.memory(
            bytes,
            fit: effectiveFit,
            errorBuilder: (_, __, ___) => _buildCategoryPhoto(effectiveFit),
          ),
        ),
      );
    }

    return _buildCategoryPhoto(effectiveFit);
  }

  Widget _buildCategoryPhoto(BoxFit fit) {
    final assetPath = 'assets/images/components/${widget.category.key}.jpg';
    return ClipRRect(
      borderRadius: BorderRadius.circular(widget.borderRadius),
      child: Container(
        height: widget.height,
        width: widget.width ?? double.infinity,
        decoration: BoxDecoration(
          color: const Color(0xFFF2F7FA),
          border: Border.all(color: AppColors.border.withAlpha(140)),
          borderRadius: BorderRadius.circular(widget.borderRadius),
        ),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              assetPath,
              fit: fit,
              errorBuilder: (_, __, ___) => Center(
                child: Icon(
                  widget.category.icon,
                  size: widget.compact ? 26 : 42,
                  color: widget.category.accentColor,
                ),
              ),
            ),
            if (!widget.compact)
              Positioned(
                right: 12,
                bottom: 10,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 9,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withAlpha(225),
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: AppColors.border),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        widget.category.icon,
                        size: 13,
                        color: AppColors.primary,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        widget.category.shortLabel,
                        style: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          color: AppColors.navy,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
