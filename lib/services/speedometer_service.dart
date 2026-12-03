import 'dart:async';
import 'dart:math';

import 'package:arzybiking/services/disposable_service.dart';
import 'package:geolocator/geolocator.dart';
import 'package:sensors_plus/sensors_plus.dart';

abstract interface class SpeedometerService {
  // Stream of speed values in meters per second
  Stream<double> get speedMpsStream;
}

class GeolocatorSpeedometerService implements SpeedometerService {
  const GeolocatorSpeedometerService();

  @override
  Stream<double> get speedMpsStream {
    const LocationSettings locationSettings = LocationSettings(
      accuracy: LocationAccuracy.high,
      distanceFilter: 1,
    );

    return Geolocator.getPositionStream(locationSettings: locationSettings)
        .map((Position position) => position.speed);
  }
}

class AccelerometerSpeedometerService implements SpeedometerService, DisposableService {
  AccelerometerSpeedometerService({
    this._sampleInterval = const Duration(milliseconds: 100),
  })  : _controller = StreamController<double>.broadcast() {
    // Subscribe to the device accelerometer and cache the latest event.
    _accelerometerSubscription =
        accelerometerEventStream().listen((event) {
      _latestEvent = event;
    });

    // Periodically sample and emit speed.
    _timer = Timer.periodic(_sampleInterval, (_) => _sample());
  }

  final Duration _sampleInterval;
  final StreamController<double> _controller;

  Timer? _timer;
  StreamSubscription<AccelerometerEvent>? _accelerometerSubscription;
  AccelerometerEvent? _latestEvent;

  double _speed = 0.0;
  double _gravityEstimate = 9.81;

  @override
  Stream<double> get speedMpsStream => _controller.stream;

  void _sample() {
    final event = _latestEvent;
    if (event == null) {
      _controller.add(0.0);
      return;
    }

    final x = event.x;
    final y = event.y;
    final z = event.z;
    final magnitude = sqrt(x * x + y * y + z * z);

    // Low-pass filter to estimate the gravity component (~9.81 m/s²).
    const alpha = 0.1;
    _gravityEstimate = _gravityEstimate * (1 - alpha) + magnitude * alpha;

    // Dynamic acceleration = total magnitude minus gravity estimate.
    final dynamicAccel = magnitude - _gravityEstimate;

    // Integrate acceleration over the sample interval to update speed.
    final dt = _sampleInterval.inMilliseconds / 1000.0;
    _speed += dynamicAccel * dt;

    // Small decay to prevent drift when the device is stationary.
    _speed *= 0.99;

    // Clamp to zero — negative speed doesn't make sense here.
    if (_speed < 0) _speed = 0;

    _controller.add(_speed);
  }

  @override
  void dispose() {
    _timer?.cancel();
    _accelerometerSubscription?.cancel();
    _controller.close();
  }
}

class MockSpeedometerService implements SpeedometerService {
  const MockSpeedometerService();

  @override
  Stream<double> get speedMpsStream => Stream.periodic(
        const Duration(seconds: 1),
        (count) => (count % 100) * 0.5, // Simulated speed values
      );
}