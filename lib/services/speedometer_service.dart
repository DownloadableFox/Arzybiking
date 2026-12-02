import 'package:geolocator/geolocator.dart';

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

class MockSpeedometerService implements SpeedometerService {
  const MockSpeedometerService();

  @override
  Stream<double> get speedMpsStream => Stream.periodic(
        const Duration(seconds: 1),
        (count) => (count % 100) * 0.5, // Simulated speed values
      );
}