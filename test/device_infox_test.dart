import 'package:flutter_test/flutter_test.dart';
import 'package:device_infox/device_infox.dart';
import 'package:device_infox/device_infox_platform_interface.dart';
import 'package:device_infox/device_infox_method_channel.dart';
import 'package:plugin_platform_interface/plugin_platform_interface.dart';

class MockDeviceInfoxPlatform
    with MockPlatformInterfaceMixin
    implements DeviceInfoxPlatform {

  @override
  Future<String?> getPlatformVersion() => Future.value('42');
}

void main() {
  final DeviceInfoxPlatform initialPlatform = DeviceInfoxPlatform.instance;

  test('$MethodChannelDeviceInfox is the default instance', () {
    expect(initialPlatform, isInstanceOf<MethodChannelDeviceInfox>());
  });

  test('getPlatformVersion', () async {
    DeviceInfox deviceInfoxPlugin = DeviceInfox();
    MockDeviceInfoxPlatform fakePlatform = MockDeviceInfoxPlatform();
    DeviceInfoxPlatform.instance = fakePlatform;

    expect(await deviceInfoxPlugin.getPlatformVersion(), '42');
  });
}
