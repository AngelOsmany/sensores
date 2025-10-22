import 'package:flutter/material.dart';
import 'package:sensors_plus/sensors_plus.dart';
import 'package:geolocator/geolocator.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';

class SensorPageMobile extends StatefulWidget {
  const SensorPageMobile({super.key});

  @override
  State<SensorPageMobile> createState() => _SensorPageMobileState();
}

class _SensorPageMobileState extends State<SensorPageMobile> {
  String? _accelerometer;
  String? _location;
  List<String> _bluetoothDevices = [];

  @override
  void initState() {
    super.initState();
    _listenToAccelerometer();
    _getLocation();
    _scanBluetooth();
  }

  void _listenToAccelerometer() {
    accelerometerEvents.listen((event) {
      setState(() {
        _accelerometer =
            'x: ${event.x.toStringAsFixed(2)}, y: ${event.y.toStringAsFixed(2)}, z: ${event.z.toStringAsFixed(2)}';
      });
    });
  }

  Future<void> _getLocation() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) return;

    LocationPermission permission = await Geolocator.requestPermission();
    if (permission == LocationPermission.denied) return;

    Position position = await Geolocator.getCurrentPosition();
    setState(() {
      _location =
          'Lat: ${position.latitude.toStringAsFixed(4)}, Lon: ${position.longitude.toStringAsFixed(4)}';
    });
  }

  void _scanBluetooth() async {
    FlutterBluePlus.startScan(timeout: const Duration(seconds: 4));

    FlutterBluePlus.scanResults.listen((results) {
      setState(() {
        _bluetoothDevices = results.map((r) {
          final deviceName = r.device.platformName;
          final deviceId = r.device.remoteId.str;
          return deviceName.isNotEmpty ? deviceName : deviceId;
        }).toList();
      });
    });

    FlutterBluePlus.isScanning.listen((isScanning) {
      if (!isScanning) FlutterBluePlus.stopScan();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Sensores (Android/iOS)')),
      body: ListView(
        children: [
          _buildSensorTile('Acelerómetro', _accelerometer ?? 'Cargando...'),
          _buildSensorTile('Ubicación (GPS)', _location ?? 'Cargando...'),
          _buildSensorTile(
            'Bluetooth',
            _bluetoothDevices.isEmpty
                ? 'Buscando dispositivos...'
                : _bluetoothDevices.join(', '),
          ),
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