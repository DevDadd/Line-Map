import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:mapping/cubit/map_cubit.dart';
import 'package:mapping/cubit/map_state.dart';

class Controls extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MapCubit, MapState>(
      builder: (context, state) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            FloatingActionButton(
              heroTag: "start",
              onPressed: () => context.read<MapCubit>().startTracking(),
              child: const Icon(Icons.play_arrow),
            ),
            const SizedBox(height: 10),
            FloatingActionButton(
              heroTag: "stop",
              onPressed: () => context.read<MapCubit>().stopTracking(),
              child: const Icon(Icons.stop),
            ),
            const SizedBox(height: 10),
            FloatingActionButton(
              heroTag: "reset",
              onPressed: () => context.read<MapCubit>().reset(),
              child: const Icon(Icons.refresh),
            ),
            if (kDebugMode) ...[
              const SizedBox(height: 10),
              FloatingActionButton(
                heroTag: "demoRoute",
                tooltip: 'Đường demo (test vẽ polyline)',
                onPressed: () => context.read<MapCubit>().loadDemoRoute(),
                child: const Icon(Icons.alt_route),
              ),
            ],
          ],
        );
      },
    );
  }
}
