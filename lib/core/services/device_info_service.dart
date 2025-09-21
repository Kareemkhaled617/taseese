import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:uuid/uuid.dart';

class DeviceInfoService {
  final DeviceInfoPlugin _deviceInfo = DeviceInfoPlugin();
  final _uuid = const Uuid();

  Future<Map<String, String>> getDeviceDetails() async {
    String deviceId = _uuid.v4();
    String deviceType = Platform.isAndroid ? "Apk" : "ios";

    try {
      if (Platform.isAndroid) {
        final info = await _deviceInfo.androidInfo;
        deviceId = info.id;
      } else if (Platform.isIOS) {
        final info = await _deviceInfo.iosInfo;
        deviceId = info.identifierForVendor ?? deviceId;
      }
    } catch (_) {}

    return {"mobile_id": deviceId, "mobile_type": deviceType};
  }
}
