import 'package:dartz/dartz.dart';
import 'package:geolocator/geolocator.dart';
import '../../core/errors/failure.dart';
import '../../domain/entities/location_entity.dart';
import '../../domain/repositories/MediaRepository.dart';
import '../datasources/location_local_data_source.dart';

class LocationRepositoryImpl implements BaseLocationRepository {
  final BaseLocationLocalDataSource dataSource;

  LocationRepositoryImpl(this.dataSource);

  @override
  Future<Either<Failure, LocationEntity>> getCurrentLocation() async {
    try {
      // 1. استدعاء الـ Data Source
      final Position position = await dataSource.getCurrentPosition();

      // 2. عملية التحويل (Mapping) إلى الكائن النظيف (Entity)
      final LocationEntity locationEntity = LocationEntity(
        latitude: position.latitude,
        longitude: position.longitude,
        accuracy: position.accuracy,
      );

      // 3. إرجاع النجاح (Right)
      return Right(locationEntity);

    }
    // 4. معالجة الأخطاء (Catching Failures)
    on Failure catch (f) {
      // إذا كان الخطأ من نوع Failure (تم رميه من الـ Data Source)، نرجعه كـ Left
      return Left(f);
    } catch (e) {
      // إذا كان خطأ غير معروف، نرجعه كـ General Failure
      return Left(GeneralLocationFailure(e.toString()));
    }
  }
}