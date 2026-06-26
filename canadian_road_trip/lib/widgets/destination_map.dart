import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:canadian_road_trip/models/destination.dart';

class DestinationMap extends StatelessWidget {
  final List<Destination> destinations;

  const DestinationMap({super.key, required this.destinations});

  @override
  Widget build(BuildContext context) {
    return FlutterMap(
      options: MapOptions(
        initialCenter: LatLng(56.1304, -106.3468), // Center of Canada
        initialZoom: 4.0,
        minZoom: 3.0,
        maxZoom: 10.0,
      ),
      children: [
        TileLayer(
          urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
          userAgentPackageName: 'com.roadtrip.canadian_road_trip',
        ),
        MarkerLayer(
          markers: destinations.map((dest) {
            return Marker(
              point: LatLng(dest.latitude, dest.longitude),
              width: 60,
              height: 60,
              child: _buildDestinationMarker(dest),
            );
          }).toList(),
        ),
      ],
    );
  }

  Widget _buildDestinationMarker(Destination dest) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: dest.isUnlocked ? Colors.green : Colors.grey,
            shape: BoxShape.circle,
            border: Border.all(
              color: Colors.white,
              width: 2,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.3),
                blurRadius: 4,
                offset: const Offset(0, 2),
              ),
            ],
          ),
          child: Icon(
            dest.isUnlocked ? Icons.check_circle : Icons.lock,
            color: Colors.white,
            size: 24,
          ),
        ),
        const SizedBox(height: 4),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(4),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 2,
              ),
            ],
          ),
          child: Text(
            dest.name,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: dest.isUnlocked ? Colors.green[700] : Colors.grey[700],
            ),
            textAlign: TextAlign.center,
          ),
        ),
      ],
    );
  }
}
