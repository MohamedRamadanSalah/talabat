// lib/features/location/presentation/cubit/location_cubit.dart
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../domain/repositories/MediaRepository.dart';

import 'media_state.dart';

class LocationCubit extends Cubit<LocationState> {
  // حقن الـ Interface (الـ Contract النظيف)
  final BaseLocationRepository repository;

  LocationCubit(this.repository) : super(LocationInitial());

  Future<void> getCurrentLocation() async {
    emit(LocationLoading());

    // 1. طلب العملية من الـ Repository (Interface)
    final result = await repository.getCurrentLocation();

    // 2. معالجة النتيجة باستخدام fold
    result.fold(
      // Left (الجانب الأيسر): هو الفشل (Failure)
          (failure) {
            //
        emit(LocationError(failure));
      },
      // Right (الجانب الأيمن): هو النجاح (LocationEntity)
          (location) {
        emit(LocationSuccess(location));
      },
    );
  }
}