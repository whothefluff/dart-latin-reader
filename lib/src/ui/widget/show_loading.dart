import 'dart:async';

import 'package:material_ui/material_ui.dart';

/// Delay and fade-in durations for the loading indicator.
const ({Duration delay, Duration fade}) loadingIndicatorEntrance = (
  // Material's indicator is a solid shape from its first frame, hence a flicker in a shorter wait
  delay: Duration(milliseconds: 500),
  // In a wait barely longer than the delay, the indicator goes away while still faint
  fade: Durations.short4,
);

Widget showLoading() => const Center(child: _DelayedLoadingIndicator());

class _DelayedLoadingIndicator extends StatefulWidget {
  const _DelayedLoadingIndicator();

  @override
  State<_DelayedLoadingIndicator> createState() => _DelayedLoadingIndicatorState();
  //
}

class _DelayedLoadingIndicatorState extends State<_DelayedLoadingIndicator> {
  late final Timer _delayTimer;
  var _isDelayOver = false;

  @override
  void initState() {
    super.initState();
    _delayTimer = Timer(
      loadingIndicatorEntrance.delay,
      () => setState(() => _isDelayOver = true),
    );
  }

  @override
  void dispose() {
    _delayTimer.cancel();
    super.dispose();
  }

  @override
  Widget build(context) => AnimatedOpacity(
    opacity: _isDelayOver ? 1 : 0,
    duration: loadingIndicatorEntrance.fade,
    // Present during the delay too, to keep its room in a list
    child: const LoadingIndicator(),
  );
  //
}
