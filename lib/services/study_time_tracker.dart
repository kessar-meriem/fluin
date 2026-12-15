import 'dart:async';

import 'package:flutter/widgets.dart';

import 'api_service.dart';

/// Counts the time the app is open in the foreground and sends it to the backend
/// (/progress/study-time) every 30 s and whenever the app goes to the background.
/// It is the single source of "temps étudié aujourd'hui".
class StudyTimeTracker with WidgetsBindingObserver {
  StudyTimeTracker._();

  static final instance = StudyTimeTracker._();

  final Stopwatch _watch = Stopwatch();
  Timer? _timer;
  int _pendingMs = 0;
  bool _started = false;
  bool _sending = false;

  void start() {
    if (_started) return;
    _started = true;
    WidgetsBinding.instance.addObserver(this);
    _resume();
  }

  void stop() {
    if (!_started) return;
    _started = false;
    WidgetsBinding.instance.removeObserver(this);
    _pause();
  }

  void _resume() {
    if (!_watch.isRunning) _watch.start();
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 30), (_) => _flush());
  }

  void _pause() {
    _timer?.cancel();
    _timer = null;
    _collect();
    _watch.stop();
    _flush();
  }

  void _collect() {
    _pendingMs += _watch.elapsedMilliseconds;
    _watch.reset();
  }

  Future<void> _flush() async {
    _collect();
    if (_sending) return;
    final seconds = (_pendingMs ~/ 1000).clamp(0, 3600);
    if (seconds <= 0) return;
    _sending = true;
    try {
      await ApiService.instance.recordStudyTime(Duration(seconds: seconds));
      _pendingMs -= seconds * 1000;
    } catch (_) {
      // Offline or backend down: keep the seconds and retry on the next flush.
    } finally {
      _sending = false;
    }
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (!_started) return;
    if (state == AppLifecycleState.resumed) {
      _resume();
    } else if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.detached ||
        state == AppLifecycleState.hidden) {
      _pause();
    }
  }
}
