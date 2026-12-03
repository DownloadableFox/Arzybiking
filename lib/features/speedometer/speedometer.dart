import 'dart:async';

import 'package:arzybiking/features/speedometer/speedometer_service.dart';
import 'package:material_ui/material_ui.dart';

enum SpeedometerUnit { metersPerSecond, kilometersPerHour, milesPerHour }

class Speedometer extends StatefulWidget {
  final SpeedometerUnit _unit;
  final SpeedometerService _speedometerService;

  const Speedometer({
    super.key,
    this._unit = SpeedometerUnit.metersPerSecond,
    this._speedometerService = const MockSpeedometerService(),
  });

  @override
  State<Speedometer> createState() => _SpeedometerState();
}

class _SpeedometerState extends State<Speedometer> {
  StreamSubscription<double>? _speedSubscription;
  double _speed = 0.0;

  @override
  void initState() {
    super.initState();
    _subscribeToSpeed();
  }

  @override
  void dispose() {
    _speedSubscription?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 200,
      height: 200,
      decoration: BoxDecoration(
        shape: BoxShape.rectangle,
        color: Colors.grey[300],
      ),
      child: Center(
        child: Text(
          'Speed: ${_speed.toStringAsFixed(2)} ${_unitToString(widget._unit)}',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }

  void _subscribeToSpeed() {
    _speedSubscription = widget._speedometerService.speedMpsStream.listen((
      speedMps,
    ) {
      setState(() {
        _speed = _convertToUnit(speedMps);
      });
    });
  }

  double _convertToUnit(double speedMps) {
    switch (widget._unit) {
      case SpeedometerUnit.metersPerSecond:
        return speedMps;
      case SpeedometerUnit.kilometersPerHour:
        return speedMps * 3.6;
      case SpeedometerUnit.milesPerHour:
        return speedMps * 2.23694;
    }
  }

  String _unitToString(SpeedometerUnit unit) {
    switch (unit) {
      case SpeedometerUnit.metersPerSecond:
        return 'm/s';
      case SpeedometerUnit.kilometersPerHour:
        return 'km/h';
      case SpeedometerUnit.milesPerHour:
        return 'mph';
    }
  }
}
