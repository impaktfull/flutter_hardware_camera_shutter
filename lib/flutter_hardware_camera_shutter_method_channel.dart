import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'flutter_hardware_camera_shutter_platform_interface.dart';

/// An implementation of [FlutterHardwareCameraShutterPlatform] that uses method channels.
class MethodChannelFlutterHardwareCameraShutter extends FlutterHardwareCameraShutterPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('flutter_hardware_camera_shutter');

  @override
  Future<String?> getPlatformVersion() async {
    final version = await methodChannel.invokeMethod<String>('getPlatformVersion');
    return version;
  }
}
