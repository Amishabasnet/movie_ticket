import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:movie_ticket/services/sensor_service.dart';

class SensorStatusScreen extends ConsumerWidget {
  const SensorStatusScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final sensorState = ref.watch(sensorProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Sensor Status'),
        backgroundColor: const Color(0xFF003366),
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSensorCard(
              title: 'Light Sensor',
              icon: Icons.light_mode,
              value: '${sensorState.lux.toStringAsFixed(2)} Lux',
              subtitle: sensorState.lux < 50 ? 'Low Light' : 'Normal Light',
            ),
            const SizedBox(height: 16),
            _buildSensorCard(
              title: 'Accelerometer',
              icon: Icons.vibration,
              value: 'X: ${sensorState.accelerometerX.toStringAsFixed(2)}\n'
                  'Y: ${sensorState.accelerometerY.toStringAsFixed(2)}\n'
                  'Z: ${sensorState.accelerometerZ.toStringAsFixed(2)}',
              subtitle: 'Orientation: ${_getOrientation(sensorState)}',
            ),
          ],
        ),
      ),
    );
  }

  String _getOrientation(SensorState state) {
    if (state.accelerometerY.abs() > state.accelerometerX.abs() &&
        state.accelerometerY.abs() > state.accelerometerZ.abs()) {
      return state.accelerometerY > 0 ? 'Portrait' : 'Portrait Upside Down';
    } else if (state.accelerometerX.abs() > state.accelerometerY.abs() &&
        state.accelerometerX.abs() > state.accelerometerZ.abs()) {
      return state.accelerometerX > 0 ? 'Landscape Left' : 'Landscape Right';
    } else {
      return 'Face Up/Down';
    }
  }

  Widget _buildSensorCard({
    required String title,
    required IconData icon,
    required String value,
    required String subtitle,
  }) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: const Color(0xFF003366).withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: const Color(0xFF003366), size: 30),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    value,
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.black87,
                      fontFamily: 'monospace',
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
