import 'dart:async';
import 'package:geolocator/geolocator.dart';
import 'package:provider/provider.dart';
import 'package:flutter/material.dart';
import '../providers/app_provider.dart';
import 'notification_service.dart';

class LocationService {
  static StreamSubscription<Position>? _positionStream;

  static Future<bool> requestPermission() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) return false;

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) return false;
    }
    if (permission == LocationPermission.deniedForever) return false;
    return true;
  }

  static Future<Position?> getNearestPosition() async {
    final granted = await requestPermission();
    if (!granted) return null;
    return await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );
  }

  static void startTracking(BuildContext context) {
    _positionStream?.cancel();

    const settings = LocationSettings(
      accuracy: LocationAccuracy.high,
      distanceFilter: 50, // update every 50 meters moved
    );

    _positionStream = Geolocator.getPositionStream(
      locationSettings: settings,
    ).listen((position) {
      final provider = context.read<AppProvider>();
      provider.updatePosition(position);

      if (provider.shouldAlert) {
        provider.markAlerted();
        final dest = provider.destinationStation!;
        NotificationService.showArrivalAlert(
          stationNameTh: dest.nameTh,
          stationNameEn: dest.nameEn,
          mode: provider.notificationMode,
        );
        NotificationService.cancelTrackingNotification();
      }
    });

    final dest = context.read<AppProvider>().destinationStation;
    if (dest != null) {
      NotificationService.showTrackingNotification(dest.nameTh);
    }
  }

  static void stopTracking() {
    _positionStream?.cancel();
    _positionStream = null;
    NotificationService.cancelTrackingNotification();
  }

  static double distanceBetween(
    double lat1, double lng1,
    double lat2, double lng2,
  ) {
    return Geolocator.distanceBetween(lat1, lng1, lat2, lng2);
  }
}
