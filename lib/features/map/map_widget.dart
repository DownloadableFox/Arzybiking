import 'package:arzybiking/features/map/map_service.dart';
import 'package:flutter/widgets.dart';
import 'package:maplibre/maplibre.dart';

class MapWidget extends StatefulWidget {
  final MapService _mapService;

  const MapWidget({super.key, required this._mapService});

  @override
  State<MapWidget> createState() => _MapWidgetState();
}

class _MapWidgetState extends State<MapWidget> {
  UserLocationTracking _trackingMode = UserLocationTracking.positionAndHeading;

  @override
  Widget build(BuildContext context) {
    return MapLibreMap(
      options: MapOptions(
        style: MapStyle.url('https://tiles.openfreemap.org/styles/dark'),
        initCamera: CameraUpdate.position(
          center: Geographic(lon: -74.0721, lat: 4.7110),
          zoom: 15,
        ),
      ),
      children: [
        UserLocationLayer(
          locations: widget._mapService.locations,
          tracking: _trackingMode,
          trackingZoom: 16,
          style: const UserLocationStyle(
            color: Color(0xFFD5E581),
            radius: 9,
            showAccuracy: true,
            showHeading: true,
          ),
          onTrackingChanged: (tracking) {
            setState(() => _trackingMode = tracking);
          },
        ),
      ],
    );
  }
}
