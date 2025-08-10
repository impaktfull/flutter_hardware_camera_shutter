import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'flutter_hardware_camera_shutter_method_channel.dart';

abstract class FlutterHardwareCameraShutterPlatform extends PlatformInterface {
  /// Constructs a FlutterHardwareCameraShutterPlatform.
  FlutterHardwareCameraShutterPlatform() : super(token: _token);

  static final Object _token = Object();

  static FlutterHardwareCameraShutterPlatform _instance = MethodChannelFlutterHardwareCameraShutter();

  /// The default instance of [FlutterHardwareCameraShutterPlatform] to use.
  ///
  /// Defaults to [MethodChannelFlutterHardwareCameraShutter].
  static FlutterHardwareCameraShutterPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [FlutterHardwareCameraShutterPlatform] when
  /// they register themselves.
  static set instance(FlutterHardwareCameraShutterPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }
}
