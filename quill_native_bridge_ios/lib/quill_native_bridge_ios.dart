import 'package:quill_native_bridge_platform_interface/quill_native_bridge_platform_interface.dart';

/// Sealbook's iOS implementation of [QuillNativeBridgePlatform]: nothing.
///
/// The published `quill_native_bridge_ios` reads rich text and images from the
/// clipboard, saves images to the photo library, opens the Photos app and asks
/// whether the app runs in the iOS Simulator. Sealbook uses none of that (paste
/// is plain text, the editor has no images), and the code made the app link the
/// Photos APIs and carry a simulator check. This package has no native code
/// and no dependency other than the platform interface.
///
/// Every feature is reported as not supported, so the editor never calls the
/// methods the interface leaves unimplemented.
class QuillNativeBridgeIos extends QuillNativeBridgePlatform {
  /// Registers this class as the default instance of [QuillNativeBridgePlatform].
  static void registerWith() {
    QuillNativeBridgePlatform.instance = QuillNativeBridgeIos();
  }

  @override
  Future<bool> isSupported(QuillNativeBridgeFeature feature) async => false;
}
