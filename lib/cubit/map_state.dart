import 'package:copy_with_extension/copy_with_extension.dart';
import 'package:equatable/equatable.dart';
import 'package:latlong2/latlong.dart';

part 'map_state.g.dart';

@CopyWith()
class MapState extends Equatable {
  const MapState({
    this.paths = const [],
    this.isTracking = false,
    this.distance = 0,
  });
  final List<LatLng> paths;
  final bool isTracking;
  final double distance;
  @override
  List<Object> get props => [paths, isTracking, distance];
}

