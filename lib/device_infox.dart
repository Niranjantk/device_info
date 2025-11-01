
import 'device_infox_platform_interface.dart';
//? Defalt On when creating a plugin in flutter
class DeviceInfox {
  Future<String?> getPlatformVersion() {
    return DeviceInfoxPlatform.instance.getPlatformVersion();
  }

  //* BATTERY LEVEL
  Future<num?> getBatteryLevel() {
    return DeviceInfoxPlatform.instance.getBatteryLevel();
  }
}
