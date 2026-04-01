import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';
import 'package:mapping/cubit/map_state.dart';

class MapCubit extends Cubit<MapState> {
  MapCubit() : super(MapState());
  StreamSubscription<Position>? _streamPosition;
  final Distance distance = const Distance();
  Future<void> startTracking() async {
    final permission = await Geolocator.requestPermission();

    if (permission == LocationPermission.denied ||
        permission == LocationPermission.deniedForever) {
      return;
    }

    emit(state.copyWith(isTracking: true));

    _streamPosition =
        Geolocator.getPositionStream(
          locationSettings: const LocationSettings(
            accuracy: LocationAccuracy.high,
            distanceFilter: 5,
          ),
        ).listen((pos) {
          final newPoint = LatLng(pos.latitude, pos.longitude);

          final updatedPath = List<LatLng>.from(state.paths)..add(newPoint);

          double newDistance = state.distance;

          if (updatedPath.length > 1) {
            final prev = updatedPath[updatedPath.length - 2];
            final d = distance.as(LengthUnit.Meter, prev, newPoint);
            if (d > 2) {
              newDistance += d;
            }
          }

          emit(state.copyWith(paths: updatedPath, distance: newDistance));
        });
  }

  Future<void> stopTracking() async {
    await _streamPosition?.cancel();
    emit(state.copyWith(isTracking: false));
  }

  void reset() {
    emit(MapState());
  }

  void loadDemoRoute() {
    const base = LatLng(21.0285, 105.8542);
    final demoPath = <LatLng>[
      const LatLng(21.0278, 105.8530),
      const LatLng(21.0283, 105.8538),
      const LatLng(21.0292, 105.8542),
      const LatLng(21.0298, 105.8550),
      const LatLng(21.0294, 105.8560),
      const LatLng(21.0285, 105.8565),
      const LatLng(21.0276, 105.8558),
      const LatLng(21.0272, 105.8548),
      base,
    ];
    var totalMeters = 0.0;
    for (var i = 1; i < demoPath.length; i++) {
      totalMeters += distance.as(
        LengthUnit.Meter,
        demoPath[i - 1],
        demoPath[i],
      );
    }
    emit(
      state.copyWith(paths: demoPath, distance: totalMeters, isTracking: false),
    );
  }

  @override
  Future<void> close() async {
    _streamPosition?.cancel();
    return super.close();
  }
}
