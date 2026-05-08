import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/station.dart';
import '../models/train_line.dart';

enum NotificationMode { soundAndVibration, soundOnly, vibrationOnly, silent }

enum TrackingState { idle, tracking, arrived }

class AppProvider extends ChangeNotifier {
  TrainLine? _selectedLine;
  Station? _boardingStation;
  Station? _destinationStation;
  TrackingState _trackingState = TrackingState.idle;
  Position? _currentPosition;
  double? _distanceToDestination;
  NotificationMode _notificationMode = NotificationMode.soundAndVibration;
  int _alertDistanceMeters = 500;
  bool _hasAlerted = false;

  TrainLine? get selectedLine => _selectedLine;
  Station? get boardingStation => _boardingStation;
  Station? get destinationStation => _destinationStation;
  TrackingState get trackingState => _trackingState;
  Position? get currentPosition => _currentPosition;
  double? get distanceToDestination => _distanceToDestination;
  NotificationMode get notificationMode => _notificationMode;
  int get alertDistanceMeters => _alertDistanceMeters;
  bool get isTracking => _trackingState == TrackingState.tracking;
  bool get hasAlerted => _hasAlerted;

  AppProvider() {
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final prefs = await SharedPreferences.getInstance();
    _alertDistanceMeters = prefs.getInt('alertDistance') ?? 500;
    final modeIndex = prefs.getInt('notificationMode') ?? 0;
    _notificationMode = NotificationMode.values[modeIndex];
    notifyListeners();
  }

  Future<void> saveSettings() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setInt('alertDistance', _alertDistanceMeters);
    await prefs.setInt('notificationMode', _notificationMode.index);
  }

  void selectLine(TrainLine line) {
    _selectedLine = line;
    _boardingStation = null;
    _destinationStation = null;
    notifyListeners();
  }

  void setBoardingStation(Station station) {
    _boardingStation = station;
    notifyListeners();
  }

  void setDestinationStation(Station station) {
    _destinationStation = station;
    notifyListeners();
  }

  void setNotificationMode(NotificationMode mode) {
    _notificationMode = mode;
    saveSettings();
    notifyListeners();
  }

  void setAlertDistance(int meters) {
    _alertDistanceMeters = meters;
    saveSettings();
    notifyListeners();
  }

  void updatePosition(Position position) {
    _currentPosition = position;
    if (_destinationStation != null) {
      _distanceToDestination = Geolocator.distanceBetween(
        position.latitude,
        position.longitude,
        _destinationStation!.lat,
        _destinationStation!.lng,
      );
    }
    notifyListeners();
  }

  void startTracking() {
    _trackingState = TrackingState.tracking;
    _hasAlerted = false;
    _distanceToDestination = null;
    notifyListeners();
  }

  void markAlerted() {
    _hasAlerted = true;
    _trackingState = TrackingState.arrived;
    notifyListeners();
  }

  void stopTracking() {
    _trackingState = TrackingState.idle;
    _hasAlerted = false;
    _distanceToDestination = null;
    notifyListeners();
  }

  void reset() {
    _selectedLine = null;
    _boardingStation = null;
    _destinationStation = null;
    stopTracking();
  }

  bool get shouldAlert =>
      isTracking &&
      !_hasAlerted &&
      _distanceToDestination != null &&
      _distanceToDestination! <= _alertDistanceMeters;
}
