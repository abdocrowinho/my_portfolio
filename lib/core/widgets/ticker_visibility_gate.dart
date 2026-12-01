// Mutes the animation tickers inside [child] while it is fully offscreen,
// so hidden widgets stop forcing canvas repaints every frame. State is kept
// alive and animations resume where they left off when [child] reappears.
import 'package:flutter/material.dart';
import 'package:visibility_detector/visibility_detector.dart';

class TickerVisibilityGate extends StatefulWidget {
  const TickerVisibilityGate({required this.child, super.key});

  final Widget child;

  @override
  State<TickerVisibilityGate> createState() => _TickerVisibilityGateState();
}

class _TickerVisibilityGateState extends State<TickerVisibilityGate> {
  final _detectorKey = UniqueKey();
  // Start enabled so first-build and entrance animations behave as before.
  bool _visible = true;

  @override
  Widget build(BuildContext context) => VisibilityDetector(
    key: _detectorKey,
    onVisibilityChanged: (info) {
      final visible = info.visibleFraction > 0;
      if (visible != _visible && mounted) {
        setState(() => _visible = visible);
      }
    },
    child: TickerMode(enabled: _visible, child: widget.child),
  );
}
