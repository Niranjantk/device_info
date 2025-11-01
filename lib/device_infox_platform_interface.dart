import 'package:plugin_platform_interface/plugin_platform_interface.dart';

import 'device_infox_method_channel.dart';

abstract class DeviceInfoxPlatform extends PlatformInterface {
  /// Constructs a DeviceInfoxPlatform.
  DeviceInfoxPlatform() : super(token: _token);

  static final Object _token = Object();

  static DeviceInfoxPlatform _instance = MethodChannelDeviceInfox();

  /// The default instance of [DeviceInfoxPlatform] to use.
  ///
  /// Defaults to [MethodChannelDeviceInfox].
  static DeviceInfoxPlatform get instance => _instance;

  /// Platform-specific implementations should set this with their own
  /// platform-specific class that extends [DeviceInfoxPlatform] when
  /// they register themselves.
  static set instance(DeviceInfoxPlatform instance) {
    PlatformInterface.verifyToken(instance, _token);
    _instance = instance;
  }

  Future<String?> getPlatformVersion() {
    throw UnimplementedError('platformVersion() has not been implemented.');
  }
  //* battery implimentations
  Future<num?> getBatteryLevel() {
    throw UnimplementedError('getBatteryLevel() has not been implemented.');
  }
}
