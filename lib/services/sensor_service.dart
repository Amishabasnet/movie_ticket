import 'dart:async';
import 'package:sensors_plus/sensors_plus.dart';
import 'package:light_sensor/light_sensor.dart';
import 'package:flutter_riverpod/legacy.dart';

class SensorState {
  final double lux;
  final double accelerometerX;
  final double accelerometerY;
  final double accelerometerZ;
  final bool isShaking;

  SensorState({
    this.lux = 0.0,
    this.accelerometerX = 0.0,
    this.accelerometerY = 0.0,
    this.accelerometerZ = 0.0,
    this.isShaking = false,
  });

  SensorState copyWith({
    double? lux,
    double? accelerometerX,
    double? accelerometerY,
    double? accelerometerZ,
    bool? isShaking,
  }) {
    return SensorState(
      lux: lux ?? this.lux,
      accelerometerX: accelerometerX ?? this.accelerometerX,
      accelerometerY: accelerometerY ?? this.accelerometerY,
      accelerometerZ: accelerometerZ ?? this.accelerometerZ,
      isShaking: isShaking ?? this.isShaking,
    );
  }
}

class SensorNotifier extends StateNotifier<SensorState> {
  StreamSubscription? _accelerometerSubscription;
  StreamSubscription? _lightSubscription;
  static const double shakeThreshold = 15.0;
  DateTime _lastShakeTime = DateTime.now();

  SensorNotifier() : super(SensorState()) {
    _initSensors();
  }

  void _initSensors() {
    _accelerometerSubscription = accelerometerEventStream().listen((AccelerometerEvent event) {
      double acceleration = (event.x.abs() + event.y.abs() + event.z.abs());
      
      bool shaking = false;
      if (acceleration > shakeThreshold) {
        final now = DateTime.now();
        if (now.difference(_lastShakeTime) > const Duration(seconds: 1)) {
          _lastShakeTime = now;
          shaking = true;
        }
      }

      state = state.copyWith(
        accelerometerX: event.x,
        accelerometerY: event.y,
        accelerometerZ: event.z,
        isShaking: shaking,
      );

      if (shaking) {
        // Reset shaking state after a short delay
        Future.delayed(const Duration(milliseconds: 500), () {
          if (mounted) {
            state = state.copyWith(isShaking: false);
          }
        });
      }
    });

    _lightSubscription = LightSensor.luxStream().listen((int lux) {
      state = state.copyWith(lux: lux.toDouble());
    });
  }

  @override
  void dispose() {
    _accelerometerSubscription?.cancel();
    _lightSubscription?.cancel();
    super.dispose();
  }
}

final sensorProvider = StateNotifierProvider<SensorNotifier, SensorState>((ref) {
  return SensorNotifier();
});
