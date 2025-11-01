import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';

import 'device_infox_platform_interface.dart';

/// An implementation of [DeviceInfoxPlatform] that uses method channels.
class MethodChannelDeviceInfox extends DeviceInfoxPlatform {
  /// The method channel used to interact with the native platform.
  @visibleForTesting
  final methodChannel = const MethodChannel('device_infox');

  @override
  Future<String?> getPlatformVersion() async {
    final version = await methodChannel.invokeMethod<String>('getPlatformVersion');
    return version;
  }
  @override
  Future<num?> getBatteryLevel() {
    return methodChannel.invokeMethod<num?>('getBatteryLevel');
  }
}
