import 'package:flutter/material.dart';
import 'package:sensors_plus/sensors_plus.dart';

class SensorPageWeb extends StatefulWidget {
  const SensorPageWeb({super.key});

  @override
  State<SensorPageWeb> createState() => _SensorPageWebState();
}

class _SensorPageWebState extends State<SensorPageWeb> {
  String? _accelerometer;

  @override
  void initState() {
    super.initState();
    accelerometerEvents.listen((event) {
      setState(() {
        _accelerometer =
            'x: ${event.x.toStringAsFixed(2)}, y: ${event.y.toStringAsFixed(2)}, z: ${event.z.toStringAsFixed(2)}';
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sensores (Web)')),
      body: ListView(
        children: [
          _buildSensorTile('Acelerómetro', _accelerometer ?? 'Cargando...'),
          _buildSensorTile('Ubicación (GPS)', 'Deshabilitado en Web'),
          _buildSensorTile('Bluetooth', 'Deshabilitado en Web'),
        ],
      ),
    );
  }

  Widget _buildSensorTile(String title, String value) {
    return Card(
      margin: const EdgeInsets.all(8.0),
      child: ListTile(
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(value),
      ),
    );
  }
}