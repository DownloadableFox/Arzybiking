import 'dart:async';

import 'package:arzybiking/features/speedometer/speedometer_service.dart';

enum SpeedUnit {
  metersPerSecond('m/s', 1.0, 'm', 1.0),
  kilometersPerHour('km/h', 3.6, 'km', 0.001),
  milesPerHour('mph', 2.23694, 'mi', 0.000621371);

  const SpeedUnit(
    this.label,
    this.factorFromMps,
    this.distanceLabel,
    this.factorFromMeters,
  );

  final String label;
  final double factorFromMps;

  final String distanceLabel;
  final double factorFromMeters;

  double convert(double speedMps) => speedMps * factorFromMps;
  double convertDistance(double meters) => meters * factorFromMeters;

  @override
  String toString() => label;
}

class SpeedStats {
  final double current;
  final double average;
  final double max;
  final double distance;
  final Duration elapsed;
  final SpeedUnit unit;

  const SpeedStats({
    required this.current,
    required this.average,
    required this.max,
    required this.distance,
    required this.elapsed,
    required this.unit,
  });

  String get distanceLabel => unit.distanceLabel;

  static const zero = SpeedStats(
    current: 0,
    average: 0,
    max: 0,
    distance: 0,
    elapsed: Duration.zero,
    unit: SpeedUnit.metersPerSecond,
  );
}

class SpeedStatsService {
  final SpeedometerService _speedometerService;
  final SpeedUnit _speedUnit;

  SpeedStatsService({
    this._speedUnit = SpeedUnit.metersPerSecond,
    this._speedometerService = const MockSpeedometerService(),
  });

  late final StreamController<SpeedStats> _controller =
      StreamController<SpeedStats>.broadcast(
        onListen: _startListening,
        onCancel: _stopListening,
      );

  StreamSubscription<double>? _speedSubscription;

  double _maxSpeedMps = 0.0;
  double _distanceMeters = 0.0;
  double _elapsedTimeSeconds = 0.0;
  double _lastSpeedMps = 0.0;
  DateTime? _lastSampleTime;

  SpeedUnit get speedUnit => _speedUnit;

  Stream<SpeedStats> get statsStream => _controller.stream;

  Stream<double> get speedStream =>
      statsStream.map((s) => s.current).distinct();

  Stream<double> get averageSpeedStream =>
      statsStream.map((s) => s.average).distinct();

  Stream<double> get maxSpeedStream => statsStream.map((s) => s.max).distinct();

  Stream<double> get distanceStream =>
      statsStream.map((s) => s.distance).distinct();

  Stream<Duration> get elapsedStream =>
      statsStream.map((s) => s.elapsed).distinct();

  void _startListening() {
    _lastSampleTime = null;
    _speedSubscription = _speedometerService.speedMpsStream.listen(
      _onSpeed,
      onError: _controller.addError,
    );
  }

  void _stopListening() {
    _speedSubscription?.cancel();
    _speedSubscription = null;
  }

  void _onSpeed(double speedMps) {
    final now = DateTime.now();
    final last = _lastSampleTime;

    // The distance traveled is updated using trapezoidal integration of the speed over time.
    if (last != null) {
      final dt = now.difference(last).inMicroseconds / 1e6;

      // Trapezoidal integration: distance covered since the previous sample.
      _distanceMeters += (_lastSpeedMps + speedMps) / 2 * dt;
      _elapsedTimeSeconds += dt;
    }

    _lastSampleTime = now;
    _lastSpeedMps = speedMps;
    _maxSpeedMps = speedMps > _maxSpeedMps ? speedMps : _maxSpeedMps;

    final averageSpeedMps = _elapsedTimeSeconds > 0
        ? _distanceMeters / _elapsedTimeSeconds
        : 0.0;

    final stats = SpeedStats(
      current: _speedUnit.convert(speedMps),
      average: _speedUnit.convert(averageSpeedMps),
      max: _speedUnit.convert(_maxSpeedMps),
      distance: _speedUnit.convertDistance(_distanceMeters),
      elapsed: Duration(microseconds: (_elapsedTimeSeconds * 1e6).round()),
      unit: _speedUnit,
    );

    _controller.add(stats);
  }

  void reset() {
    _maxSpeedMps = 0.0;
    _distanceMeters = 0.0;
    _elapsedTimeSeconds = 0.0;
    _lastSpeedMps = 0.0;
    _lastSampleTime = null;

    final stats = SpeedStats(
      current: 0.0,
      average: 0.0,
      max: 0.0,
      distance: 0.0,
      elapsed: Duration.zero,
      unit: _speedUnit,
    );

    _controller.add(stats);
  }

  void dispose() {
    _stopListening();
    _controller.close();
  }
}
