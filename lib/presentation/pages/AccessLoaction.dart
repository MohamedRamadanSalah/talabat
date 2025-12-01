// lib/features/location/presentation/pages/location_screen.dart
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubits/MediaCubit/media_cubit.dart';
import '../cubits/MediaCubit/media_state.dart';


class AccessLoaction extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final cubit = BlocProvider.of<LocationCubit>(context);

    return Scaffold(
      appBar: AppBar(title: Text('عرض الموقع بـ Clean Arch')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 1. زر التنفيذ
            ElevatedButton.icon(
              onPressed: cubit.getCurrentLocation,
              icon: Icon(Icons.location_on),
              label: Text('جلب الموقع الحالي'),
            ),
            SizedBox(height: 30),

            // 2. مراقب الحالة (BlocBuilder)
            BlocBuilder<LocationCubit, LocationState>(
              builder: (context, state) {
                //

                if (state is LocationLoading) {
                  return CircularProgressIndicator();
                }

                else if (state is LocationSuccess) {
                  return Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        children: [
                          Text('تم جلب الموقع بنجاح!', style: TextStyle(fontWeight: FontWeight.bold)),
                          SizedBox(height: 8),
                          Text('Latitude: ${state.location.latitude}'),
                          Text('Longitude: ${state.location.longitude}'),
                          Text('الدقة: ${state.location.accuracy?.toStringAsFixed(2) ?? 'N/A'} متر'),
                        ],
                      ),
                    ),
                  );
                }

                else if (state is LocationError) {
                  // عرض رسالة الخطأ النظيف (Failure) للمستخدم
                  return Text(
                    'خطأ الموقع: ${state.failure.message}',
                    style: TextStyle(color: Colors.red),
                    textAlign: TextAlign.center,
                  );
                }

                return Text('اضغط على الزر لجلب موقعك.');
              },
            ),
          ],
        ),
      ),
    );
  }
}