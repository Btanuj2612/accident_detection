import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class HospitalListScreen extends StatefulWidget {
  @override
  _HospitalListScreenState createState() => _HospitalListScreenState();
}

class _HospitalListScreenState extends State<HospitalListScreen> {
  List<dynamic> hospitals = [];

  @override
  void initState() {
    super.initState();
    _fetchHospitals();
  }

  Future<void> _fetchHospitals() async {
    final response = await http.get(Uri.parse('http://192.168.174.1:8000/api/hospitals/'));
    
    if (response.statusCode == 200) {
      setState(() {
        hospitals = jsonDecode(response.body);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFF2A2D3E),
        title: Text('Nearby Hospitals'),
      ),
      body: hospitals.isEmpty
          ? Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: hospitals.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(
                    hospitals[index]['name'],
                    style: TextStyle(color: Colors.white),
                  ),
                  subtitle: Text(
                    hospitals[index]['address'],
                    style: TextStyle(color: Colors.grey),
                  ),
                );
              },
            ),
    );
  }
}