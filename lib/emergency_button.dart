import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class EmergencyButton extends StatefulWidget {
  @override
  _EmergencyButtonState createState() => _EmergencyButtonState();
}

class _EmergencyButtonState extends State<EmergencyButton> {
  bool _isLoading = false;
  String _message = '';
  final String authToken = '0c9aa72c22e786e3ef45cdf4fd0ecc4329c9027e'; // Replace with the token you generated

  Future<void> _sendEmergencyAlert() async {
    setState(() {
      _isLoading = true;
      _message = '';
    });

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        setState(() {
          _message = 'Location permissions denied';
          _isLoading = false;
        });
        return;
      }
    }

    Position position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    final response = await http.post(
      Uri.parse('http://192.168.174.1:8000/api/emergency/'),
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Token $authToken', // Include the token in the header
      },
      body: jsonEncode({
        'latitude': position.latitude,
        'longitude': position.longitude,
      }),
    );

    setState(() {
      _isLoading = false;
      if (response.statusCode == 200) {
        _message = 'Emergency alert sent via email!';
      } else {
        _message = 'Failed to send alert: ${response.statusCode}';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        ElevatedButton(
          onPressed: _isLoading ? null : _sendEmergencyAlert,
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red,
            padding: EdgeInsets.symmetric(horizontal: 40, vertical: 20),
          ),
          child: _isLoading
              ? CircularProgressIndicator(color: Colors.white)
              : Text(
                  'Emergency',
                  style: TextStyle(fontSize: 20, color: Colors.white),
                ),
        ),
        SizedBox(height: 20),
        Text(
          _message,
          style: TextStyle(color: Colors.white, fontSize: 16),
        ),
      ],
    );
  }
}