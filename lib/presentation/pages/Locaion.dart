import 'dart:async';
import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;

class SimpleRouteTrackingScreen extends StatefulWidget {
  const SimpleRouteTrackingScreen({super.key});

  @override
  State<SimpleRouteTrackingScreen> createState() => _SimpleRouteTrackingScreenState();
}

class _SimpleRouteTrackingScreenState extends State<SimpleRouteTrackingScreen> {
  // 🎯 المتحكمات الأساسية
  GoogleMapController? _mapController;
  StreamSubscription<Position>? _positionStream;

  // 🎯 المواقع
  LatLng? _currentPosition;
  LatLng? _destinationPosition;

  // 🎯 المسارات
  final Set<Marker> _markers = {};
  final Set<Polyline> _polylines = {};
  List<LatLng> _routeCoordinates = [];

  // 🎯 حالة التطبيق
  double _distanceToDestination = 0.0;
  bool _isLoading = true;
  bool _isTracking = false;
  bool _isCalculatingRoute = false;

  // 🎯 مفتاح API
  final String _apiKey = "AIzaSyB6vzEDMiATOrl9Lo0THMP-lRR5H-L4Aa8";

  @override
  void initState() {
    super.initState();
    _initializeLocation();
  }

  @override
  void dispose() {
    _positionStream?.cancel();
    _mapController?.dispose();
    super.dispose();
  }

  // 🎯 تهيئة الموقع
  Future<void> _initializeLocation() async {
    try {
      // التحقق من الصلاحيات
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        _showError('يرجى تفعيل خدمة الموقع');
        return;
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          _showError('تم رفض صلاحيات الموقع');
          return;
        }
      }

      // جلب الموقع الحالي
      await _getCurrentLocation();
      _startLocationTracking();

      setState(() => _isLoading = false);
    } catch (e) {
      _showError('فشل في تهيئة الموقع');
      setState(() => _isLoading = false);
    }
  }

  // 🎯 جلب الموقع الحالي
  Future<void> _getCurrentLocation() async {
    try {
      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.best,
      );

      setState(() {
        _currentPosition = LatLng(position.latitude, position.longitude);
      });

      _updateCurrentMarker(_currentPosition!);
      _moveCameraToPosition(_currentPosition!);
    } catch (e) {
      // استخدام موقع افتراضي
      setState(() {
        _currentPosition = const LatLng(24.7136, 46.6753);
      });
    }
  }

  // 🎯 تتبع الموقع
  void _startLocationTracking() {
    _positionStream = Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.bestForNavigation,
        distanceFilter: 10, // تحديث كل 10 أمتار
      ),
    ).listen((Position position) {
      if (!mounted) return;

      final newPosition = LatLng(position.latitude, position.longitude);

      setState(() => _currentPosition = newPosition);
      _updateCurrentMarker(newPosition);

      if (_destinationPosition != null) {
        _calculateRemainingDistance();
      }
    });
  }

  // 🎯 تحديث علامة الموقع الحالي
  void _updateCurrentMarker(LatLng position) {
    _markers.removeWhere((marker) => marker.markerId.value == 'current');

    _markers.add(
      Marker(
        markerId: const MarkerId('current'),
        position: position,
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueBlue),
      ),
    );
  }

  // 🎯 اختيار الوجهة
  void _selectDestination(LatLng position) {
    if (_isCalculatingRoute) return;

    setState(() {
      _destinationPosition = position;
      _isTracking = true;
    });

    _updateDestinationMarker(position);
    _calculateRoute();
  }

  void _updateDestinationMarker(LatLng position) {
    _markers.removeWhere((marker) => marker.markerId.value == 'destination');

    _markers.add(
      Marker(
        markerId: const MarkerId('destination'),
        position: position,
        icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueRed),
      ),
    );
  }

  // 🎯 حساب المسار باستخدام Google Directions API
  Future<void> _calculateRoute() async {
    if (_currentPosition == null || _destinationPosition == null) return;

    _isCalculatingRoute = true;
    setState(() {});

    try {
      final origin = '${_currentPosition!.latitude},${_currentPosition!.longitude}';
      final destination = '${_destinationPosition!.latitude},${_destinationPosition!.longitude}';

      final url = Uri.parse(
          'https://maps.googleapis.com/maps/api/directions/json?'
              'origin=$origin&'
              'destination=$destination&'
              'mode=driving&'
              'key=$_apiKey'
      );

      final response = await http.get(url).timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = json.decode(response.body);

        if (data['status'] == 'OK') {
          final route = data['routes'][0];
          final points = route['overview_polyline']['points'];

          _routeCoordinates = _decodePolyline(points);
          _drawRoute();
          _calculateRouteInfo();

        } else {
          _showError('لم يتم العثور على مسار');
        }
      } else {
        throw Exception('HTTP ${response.statusCode}');
      }
    } catch (e) {
      _showError('خطأ في حساب المسار');
    } finally {
      _isCalculatingRoute = false;
      if (mounted) setState(() {});
    }
  }

  // 🎯 فك تشفير polyline points
  List<LatLng> _decodePolyline(String encoded) {
    List<LatLng> points = [];
    int index = 0, len = encoded.length;
    int lat = 0, lng = 0;

    while (index < len) {
      int b, shift = 0, result = 0;

      do {
        b = encoded.codeUnitAt(index++) - 63;
        result |= (b & 0x1f) << shift;
        shift += 5;
      } while (b >= 0x20);

      int dlat = ((result & 1) != 0 ? ~(result >> 1) : (result >> 1));
      lat += dlat;

      shift = 0;
      result = 0;

      do {
        b = encoded.codeUnitAt(index++) - 63;
        result |= (b & 0x1f) << shift;
        shift += 5;
      } while (b >= 0x20);

      int dlng = ((result & 1) != 0 ? ~(result >> 1) : (result >> 1));
      lng += dlng;

      points.add(LatLng(lat / 1E5, lng / 1E5));
    }

    return points;
  }

  // 🎯 رسم المسار
  void _drawRoute() {
    _polylines.removeWhere((polyline) => polyline.polylineId.value == 'route');

    if (_routeCoordinates.length > 1) {
      _polylines.add(
        Polyline(
          polylineId: const PolylineId('route'),
          points: _routeCoordinates,
          color: Colors.green,
          width: 5,
        ),
      );
    }

    _zoomToFitRoute();
  }

  // 🎯 حساب معلومات المسار
  void _calculateRouteInfo() {
    if (_currentPosition == null || _destinationPosition == null) return;

    _distanceToDestination = Geolocator.distanceBetween(
      _currentPosition!.latitude,
      _currentPosition!.longitude,
      _destinationPosition!.latitude,
      _destinationPosition!.longitude,
    );
  }

  // 🎯 حساب المسافة المتبقية
  void _calculateRemainingDistance() {
    if (_currentPosition == null || _destinationPosition == null) return;

    setState(() {
      _distanceToDestination = Geolocator.distanceBetween(
        _currentPosition!.latitude,
        _currentPosition!.longitude,
        _destinationPosition!.latitude,
        _destinationPosition!.longitude,
      );
    });
  }

  // 🎯 تحريك الكاميرا
  void _moveCameraToPosition(LatLng position, {double zoom = 16.0}) {
    _mapController?.animateCamera(
      CameraUpdate.newLatLngZoom(position, zoom),
    );
  }

  void _zoomToFitRoute() {
    if (_routeCoordinates.isEmpty) return;

    double minLat = _routeCoordinates.first.latitude;
    double maxLat = _routeCoordinates.first.latitude;
    double minLng = _routeCoordinates.first.longitude;
    double maxLng = _routeCoordinates.first.longitude;

    for (final point in _routeCoordinates) {
      minLat = minLat < point.latitude ? minLat : point.latitude;
      maxLat = maxLat > point.latitude ? maxLat : point.latitude;
      minLng = minLng < point.longitude ? minLng : point.longitude;
      maxLng = maxLng > point.longitude ? maxLng : point.longitude;
    }

    final bounds = LatLngBounds(
      southwest: LatLng(minLat, minLng),
      northeast: LatLng(maxLat, maxLng),
    );

    _mapController?.animateCamera(
      CameraUpdate.newLatLngBounds(bounds, 50),
    );
  }

  // 🎯 إعادة التعيين
  void _resetTracking() {
    setState(() {
      _destinationPosition = null;
      _isTracking = false;
      _distanceToDestination = 0.0;
      _routeCoordinates.clear();
    });

    _markers.removeWhere((marker) => marker.markerId.value == 'destination');
    _polylines.removeWhere((polyline) => polyline.polylineId.value == 'route');

    if (_currentPosition != null) {
      _moveCameraToPosition(_currentPosition!);
    }
  }

  // 🎯 الذهاب إلى موقعي الحالي
  void _goToMyLocation() {
    if (_currentPosition != null) {
      _moveCameraToPosition(_currentPosition!);
    } else {
      _getCurrentLocation();
    }
  }

  // 🎯 عرض الأخطاء
  void _showError(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
        duration: const Duration(seconds: 3),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('تتبع المسار'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: _buildBody(),
      floatingActionButton: _buildFloatingActions(),
    );
  }

  Widget _buildBody() {
    if (_isLoading) {
      return const Center(
        child: CircularProgressIndicator(),
      );
    }

    return Stack(
      children: [
        GoogleMap(
          initialCameraPosition: CameraPosition(
            target: _currentPosition ?? const LatLng(24.7136, 46.6753),
            zoom: 15,
          ),
          markers: _markers,
          polylines: _polylines,
          myLocationEnabled: true,
          myLocationButtonEnabled: false,
          zoomControlsEnabled: false,
          onMapCreated: (controller) {
            _mapController = controller;
            if (_currentPosition != null) {
              controller.animateCamera(
                CameraUpdate.newLatLng(_currentPosition!),
              );
            }
          },
          onTap: _selectDestination,
          padding: EdgeInsets.only(bottom: _isTracking ? 120 : 0),
        ),

        if (_isTracking) _buildTrackingCard(),
      ],
    );
  }

  Widget _buildTrackingCard() {
    return Positioned(
      bottom: 20,
      left: 20,
      right: 20,
      child: Card(
        elevation: 8,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              if (_isCalculatingRoute)
                const LinearProgressIndicator()
              else
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text(
                      'المسافة إلى الوجهة:',
                      style: TextStyle(fontSize: 16),
                    ),
                    Text(
                      '${(_distanceToDestination / 1000).toStringAsFixed(1)} كم',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                  ],
                ),
              const SizedBox(height: 10),
              ElevatedButton(
                onPressed: _resetTracking,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                ),
                child: const Text('إلغاء التتبع'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildFloatingActions() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        FloatingActionButton(
          onPressed: _goToMyLocation,
          backgroundColor: Colors.blue,
          foregroundColor: Colors.white,
          child: const Icon(Icons.my_location),
        ),
      ],
    );
  }
}