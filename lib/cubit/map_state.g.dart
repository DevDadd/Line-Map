// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'map_state.dart';

// **************************************************************************
// CopyWithGenerator
// **************************************************************************

abstract class _$MapStateCWProxy {
  MapState paths(List<LatLng> paths);

  MapState isTracking(bool isTracking);

  MapState distance(double distance);

  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `MapState(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MapState(...).copyWith(id: 12, name: "My name")
  /// ```
  MapState call({List<LatLng> paths, bool isTracking, double distance});
}

/// Callable proxy for `copyWith` functionality.
/// Use as `instanceOfMapState.copyWith(...)` or call `instanceOfMapState.copyWith.fieldName(value)` for a single field.
class _$MapStateCWProxyImpl implements _$MapStateCWProxy {
  const _$MapStateCWProxyImpl(this._value);

  final MapState _value;

  @override
  MapState paths(List<LatLng> paths) => call(paths: paths);

  @override
  MapState isTracking(bool isTracking) => call(isTracking: isTracking);

  @override
  MapState distance(double distance) => call(distance: distance);

  @override
  /// Creates a new instance with the provided field values.
  /// Passing `null` to a nullable field nullifies it, while `null` for a non-nullable field is ignored. To update a single field use `MapState(...).copyWith.fieldName(value)`.
  ///
  /// Example:
  /// ```dart
  /// MapState(...).copyWith(id: 12, name: "My name")
  /// ```
  MapState call({
    Object? paths = const $CopyWithPlaceholder(),
    Object? isTracking = const $CopyWithPlaceholder(),
    Object? distance = const $CopyWithPlaceholder(),
  }) {
    return MapState(
      paths: paths == const $CopyWithPlaceholder() || paths == null
          ? _value.paths
          // ignore: cast_nullable_to_non_nullable
          : paths as List<LatLng>,
      isTracking:
          isTracking == const $CopyWithPlaceholder() || isTracking == null
          ? _value.isTracking
          // ignore: cast_nullable_to_non_nullable
          : isTracking as bool,
      distance: distance == const $CopyWithPlaceholder() || distance == null
          ? _value.distance
          // ignore: cast_nullable_to_non_nullable
          : distance as double,
    );
  }
}

extension $MapStateCopyWith on MapState {
  /// Returns a callable class used to build a new instance with modified fields.
  /// Example: `instanceOfMapState.copyWith(...)` or `instanceOfMapState.copyWith.fieldName(...)`.
  // ignore: library_private_types_in_public_api
  _$MapStateCWProxy get copyWith => _$MapStateCWProxyImpl(this);
}
