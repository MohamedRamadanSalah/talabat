import 'package:geolocator/geolocator.dart';
import 'package:permission_handler/permission_handler.dart';

import '../../core/errors/failure.dart';

abstract class BaseLocationLocalDataSource {
  Future<Position> getCurrentPosition();
}

class LocationLocalDataSource implements BaseLocationLocalDataSource {
  @override
  Future<Position> getCurrentPosition() async {
    // 1. طلب صلاحيات الموقع باستخدام permission_handler
    PermissionStatus status = await Permission.location.request();
    if (!status.isGranted) {
      throw LocationPermissionFailure(
          'لم يتم منح صلاحية الوصول إلى الموقع.');
    }

    // 2. فحص تفعيل خدمة الـ GPS
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      throw LocationServiceFailure(
          'يرجى تفعيل خدمة GPS/الموقع على جهازك.');
    }

    // 3. جلب الموقع الفعلي
    try {
      return await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
      );
    } catch (e) {
      throw LocationRetrieveFailure(
          'تعذر الحصول على الموقع الحالي. حاول مرة أخرى.');
    }
  }
}
