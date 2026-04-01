import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:mapping/controls.dart';
import 'package:mapping/cubit/map_cubit.dart';
import 'package:mapping/cubit/map_state.dart';

class TrackingPage extends StatelessWidget {
  const TrackingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<MapCubit, MapState>(
        builder: (context, state) {
          final center = state.paths.isNotEmpty
              ? state.paths.last
              : LatLng(21.0285, 105.8542); // Hanoi

          return FlutterMap(
            options: MapOptions(initialCenter: center, initialZoom: 16),
            children: [
              // CARTO basemaps (OSM data) — public OSM tile servers are not meant
              // for heavy app traffic; see https://operations.osmfoundation.org/policies/tiles
              TileLayer(
                urlTemplate:
                    'https://{s}.basemaps.cartocdn.com/light_all/{z}/{x}/{y}.png',
                subdomains: const ['a', 'b', 'c', 'd'],
                userAgentPackageName: 'com.example.mapping',
              ),
              // SimpleAttributionWidget(
              //   source: const Text('OpenStreetMap contributors, CARTO'),
              // ),

              // DRAW PATH (empty list breaks LatLngBounds inside flutter_map)
              if (state.paths.length >= 2)
                PolylineLayer(
                  polylines: [
                    Polyline(
                      points: state.paths,
                      strokeWidth: 5,
                      color: Colors.blue,
                    ),
                  ],
                ),

              // CURRENT POSITION MARKER
              if (state.paths.isNotEmpty)
                MarkerLayer(
                  markers: [
                    Marker(
                      point: state.paths.last,
                      width: 40,
                      height: 40,
                      child: const Icon(
                        Icons.location_pin,
                        color: Colors.red,
                        size: 40,
                      ),
                    ),
                  ],
                ),
            ],
          );
        },
      ),

      floatingActionButton: Controls(),
    );
  }
}
