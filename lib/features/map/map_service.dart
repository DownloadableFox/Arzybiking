import 'package:maplibre/maplibre.dart';
import 'package:maplibre_geolocator/maplibre_geolocator.dart';

class MapService {
  Stream<UserLocation> get locations {
    return geolocatorUserLocations();
  }
}
