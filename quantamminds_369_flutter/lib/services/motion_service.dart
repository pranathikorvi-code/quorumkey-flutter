import 'dart:async';
import 'dart:math' as math;

import 'package:sensors_plus/sensors_plus.dart';

/// Detects a deliberate "shake" gesture from accelerometer spikes.
///
/// This is a collaborative signal for the demo — it is NOT proof that a
/// physical device was shaken. Emits `true` once per detected shake, then
/// enforces a cooldown so a single shake does not fire repeatedly.
class ShakeDetector {
  ShakeDetector({
    this.spikeThreshold = 20.0,
    this.requiredSpikes = 3,
    this.spikeWindow = const Duration(milliseconds: 900),
    this.cooldown = const Duration(seconds: 2),
  });

  /// Minimum change in acceleration (m/s^2) between two samples to count
  /// as a spike.
  final double spikeThreshold;

  /// How many spikes must land inside [spikeWindow] to count as a shake.
  final int requiredSpikes;
  final Duration spikeWindow;

  /// Minimum time between two emitted shakes.
  final Duration cooldown;

  final _controller = StreamController<bool>.broadcast();
  StreamSubscription<AccelerometerEvent>? _sub;
  AccelerometerEvent? _previous;
  int _spikes = 0;
  DateTime _windowStart = DateTime.fromMillisecondsSinceEpoch(0);
  DateTime _lastEmit = DateTime.fromMillisecondsSinceEpoch(0);
  bool _listening = false;

  /// Broadcast stream that emits `true` each time a shake is detected.
  Stream<bool> get shakes => _controller.stream;

  bool get isListening => _listening;

  void start() {
    if (_listening) return;
    _listening = true;
    _sub = accelerometerEventStream(
      samplingPeriod: const Duration(milliseconds: 50),
    ).listen(_onEvent, onError: (_) {});
  }

  Future<void> stop() async {
    _listening = false;
    await _sub?.cancel();
    _sub = null;
    _previous = null;
    _spikes = 0;
  }

  Future<void> dispose() async {
    await stop();
    await _controller.close();
  }

  void _onEvent(AccelerometerEvent event) {
    final previous = _previous;
    _previous = event;
    if (previous == null) return;

    final dx = event.x - previous.x;
    final dy = event.y - previous.y;
    final dz = event.z - previous.z;
    final delta = math.sqrt(dx * dx + dy * dy + dz * dz);
    if (delta < spikeThreshold) return;

    final now = DateTime.now();
    if (now.difference(_windowStart) > spikeWindow) {
      _windowStart = now;
      _spikes = 0;
    }
    _spikes++;

    if (_spikes >= requiredSpikes &&
        now.difference(_lastEmit) > cooldown &&
        !_controller.isClosed) {
      _spikes = 0;
      _lastEmit = now;
      _controller.add(true);
    }
  }
}
