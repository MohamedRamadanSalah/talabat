import 'package:dartz/dartz.dart';
import '../../core/errors/failure.dart';
import '../entities/location_entity.dart';

abstract class BaseLocationRepository {
  // Either <الخطأ, النجاح>
  // نطلب جلب الموقع الحالي وننتظر إما خطأ (Failure) أو كائن الموقع (LocationEntity)
  Future<Either<Failure, LocationEntity>> getCurrentLocation();
}