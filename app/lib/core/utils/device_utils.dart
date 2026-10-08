import 'package:device_info_plus/device_info_plus.dart';
import 'dart:io';
import 'package:expense_simplified/core/utils/logger.dart';

class DeviceUtils {
  DeviceUtils._(); // private constructor to prevent instantiation

  static final DeviceInfoPlugin _deviceInfo = DeviceInfoPlugin();

  /// Returns true if the app is running on a physical mobile device (iOS or Android)
  static Future<bool> get isPhysicalMobile async {
    if (!(Platform.isAndroid || Platform.isIOS)) return false;
    try {
      if (Platform.isAndroid) {
        final AndroidDeviceInfo androidInfo = await _deviceInfo.androidInfo;
        return androidInfo.isPhysicalDevice;
      } else if (Platform.isIOS) {
        final IosDeviceInfo iosInfo = await _deviceInfo.iosInfo;
        return iosInfo.isPhysicalDevice;
      }
    } catch (e) {
      // Fallback to false if any error occurs
      return false;
    }
    return false;
  }

  /// Returns true if running on an emulator or simulator
  static Future<bool> get isEmulator async => !(await isPhysicalMobile);

  /// Checks if Impeller renderer is likely supported on this device.
  /// Returns `true` if safe to use Impeller, `false` if it should be disabled.
  static Future<bool> get isImpellerSupportedDevice async {
    final isPhysicalMobile = await DeviceUtils.isPhysicalMobile;

    Log.d('isPhysicalMobile : $isPhysicalMobile');

    if (!isPhysicalMobile) return false;

    if (Platform.isIOS) {
      // Impeller is generally well-supported on physical iOS devices
      return true;
    }

    final info = await DeviceInfoPlugin().androidInfo;
    final model = info.model.toLowerCase();
    final manufacturer = info.manufacturer.toLowerCase();

    // Known problem devices (GPU shader incompatibility or Impeller crash)
    final isProblematicBrand =
        manufacturer.contains('vivo') ||
        manufacturer.contains('oppo') ||
        manufacturer.contains('realme') ||
        manufacturer.contains('oneplus'); // same family (BBK Electronics)

    if (isProblematicBrand) {
      Log.w('⚠️ Impeller is not supported on $manufacturer $model due to GPU issues.');
      return false;
    }

    return true;
  }
}
