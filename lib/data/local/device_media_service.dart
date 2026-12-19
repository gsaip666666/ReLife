import 'package:image_picker/image_picker.dart';

import '../../domain/services/media_service.dart';

/// Platform-safe image capture & gallery upload service built on `image_picker`.
/// Stores raw bytes (`Uint8List`) so captured component images display cleanly
/// across Android, iOS, and Web without `dart:io` file-path assumptions.
class DeviceMediaService implements MediaService {
  DeviceMediaService({ImagePicker? picker}) : _picker = picker ?? ImagePicker();

  final ImagePicker _picker;

  @override
  Future<CapturedMedia?> pickFromCamera() async {
    return _pick(ImageSource.camera, 'Camera Capture');
  }

  @override
  Future<CapturedMedia?> pickFromGallery() async {
    return _pick(ImageSource.gallery, 'Gallery Upload');
  }

  Future<CapturedMedia?> _pick(ImageSource source, String sourceLabel) async {
    try {
      final XFile? file = await _picker.pickImage(
        source: source,
        maxWidth: 1280,
        maxHeight: 1280,
        imageQuality: 84,
      );
      if (file == null) return null;
      final bytes = await file.readAsBytes();
      return CapturedMedia(
        bytes: bytes,
        label: file.name,
        source: sourceLabel,
      );
    } catch (_) {
      // Gracefully return null when camera hardware is unavailable (e.g. emulator).
      return null;
    }
  }
}
