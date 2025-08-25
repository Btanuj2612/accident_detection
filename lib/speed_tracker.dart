import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';

class SpeedTrackerScreen extends StatefulWidget {
  @override
  _SpeedTrackerScreenState createState() => _SpeedTrackerScreenState();
}

class _SpeedTrackerScreenState extends State<SpeedTrackerScreen> {
  double _speed = 0.0;

  @override
  void initState() {
    super.initState();
    _startTrackingSpeed();
  }

  Future<void> _startTrackingSpeed() async {
    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) return;
    }

    Geolocator.getPositionStream(
      locationSettings: LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: 10,
      ),
    ).listen((Position position) {
      setState(() {
        _speed = position.speed * 3.6; // Convert m/s to km/h
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFF2A2D3E),
        title: Text('Speed Tracker'),
      ),
      body: Center(
        child: Text(
          'Speed: ${_speed.toStringAsFixed(1)} km/h',
          style: TextStyle(color: Colors.white, fontSize: 24),
        ),
      ),
    );
  }
}