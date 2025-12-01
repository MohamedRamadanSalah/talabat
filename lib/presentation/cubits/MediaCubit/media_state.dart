// lib/features/location/presentation/cubit/location_state.dart

import '../../../core/errors/failure.dart';
import '../../../domain/entities/location_entity.dart';

abstract class LocationState {}

class LocationInitial extends LocationState {}

class LocationLoading extends LocationState {}

class LocationSuccess extends LocationState {
  final LocationEntity location;
  LocationSuccess(this.location);
}

class LocationError extends LocationState {
  final Failure failure;
  LocationError(this.failure);
}