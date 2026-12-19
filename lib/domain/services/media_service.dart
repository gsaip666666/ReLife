import 'dart:typed_data';

class CapturedMedia {
  const CapturedMedia({
    required this.bytes,
    required this.label,
    required this.source,
  });

  final Uint8List bytes;
  final String label;
  final String source;
}

/// Contract for capturing component images via device camera or photo gallery.
abstract class MediaService {
  Future<CapturedMedia?> pickFromCamera();

  Future<CapturedMedia?> pickFromGallery();
}
