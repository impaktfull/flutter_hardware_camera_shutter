import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_hardware_camera_shutter/flutter_hardware_camera_shutter.dart';
import 'package:flutter_hardware_camera_shutter/flutter_hardware_camera_shutter_platform_interface.dart';
import 'package:flutter_hardware_camera_shutter/flutter_hardware_camera_shutter_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockFlutterHardwareCameraShutterPlatform
    with MockPlatformInterfaceMixin
    implements FlutterHardwareCameraShutterPlatform {

  @override
  Future<String?> getPlatformVersion() => Future.value('42');
}

void main() {
  final FlutterHardwareCameraShutterPlatform initialPlatform = FlutterHardwareCameraShutterPlatform.instance;

  test('$MethodChannelFlutterHardwareCameraShutter is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelFlutterHardwareCameraShutter>());
  });

  test('getPlatformVersion', () async {
    FlutterHardwareCameraShutter flutterHardwareCameraShutterPlugin = FlutterHardwareCameraShutter();
    MockFlutterHardwareCameraShutterPlatform fakePlatform = MockFlutterHardwareCameraShutterPlatform();
    FlutterHardwareCameraShutterPlatform.instance = fakePlatform;

    expect(await flutterHardwareCameraShutterPlugin.getPlatformVersion(), '42');
  });
}
