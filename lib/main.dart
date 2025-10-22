import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart' show kIsWeb;

// Importa ambos archivos directamente
import 'sensor_page_web.dart';
import 'sensor_page_mobile.dart';

void main() {
  runApp(const SensorApp());
}

class SensorApp extends StatelessWidget {
  const SensorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Sensores del Dispositivo',
      theme: ThemeData(primarySwatch: Colors.blueGrey),
      home: kIsWeb ? SensorPageWeb() : SensorPageMobile(),
    );
  }
}