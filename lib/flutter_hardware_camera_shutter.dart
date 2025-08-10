
import 'flutter_hardware_camera_shutter_platform_interface.dart';

class FlutterHardwareCameraShutter {
  Future<String?> getPlatformVersion() {
    return FlutterHardwareCameraShutterPlatform.instance.getPlatformVersion();
  }
}
