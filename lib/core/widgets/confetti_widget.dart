// lib/core/widgets/confetti_widget.dart
import 'package:flutter/material.dart';
import 'package:confetti/confetti.dart';

class ConfettiWidgetCommon extends StatefulWidget {
  final bool play;
  final double blastForce;

  const ConfettiWidgetCommon({
    Key? key,
    required this.play,
    this.blastForce = 5,
  }) : super(key: key);

  @override
  State<ConfettiWidgetCommon> createState() => _ConfettiWidgetCommonState();
}

class _ConfettiWidgetCommonState extends State<ConfettiWidgetCommon> {
  late ConfettiController _ctrl;

  @override
  void initState() {
    super.initState();
    _ctrl = ConfettiController(duration: const Duration(seconds: 1));

    if (widget.play) {
      _ctrl.play();
    }
  }

  @override
  void didUpdateWidget(covariant ConfettiWidgetCommon oldWidget) {
    super.didUpdateWidget(oldWidget);

    // FIXED: compare enum instead of invalid property
    if (widget.play && _ctrl.state != ConfettiControllerState.playing) {
      _ctrl.play();
    }
  }

  @override
  Widget build(BuildContext context) {
    return ConfettiWidget(
      confettiController: _ctrl,
      blastDirectionality: BlastDirectionality.explosive,
      shouldLoop: false,
      emissionFrequency: 0.05,
      numberOfParticles: 20,
      maxBlastForce: widget.blastForce,
      minBlastForce: widget.blastForce / 2,
    );
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }
}
