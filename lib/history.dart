import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class HistoryScreen extends StatefulWidget {
  @override
  _HistoryScreenState createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  List<dynamic> history = [];
  final String authToken = '0c9aa72c22e786e3ef45cdf4fd0ecc4329c9027e'; // Replace with the token you generated

  @override
  void initState() {
    super.initState();
    _fetchHistory();
  }

  Future<void> _fetchHistory() async {
    final response = await http.get(
      Uri.parse('http://192.168.174.1:8000/api/history/'),
      headers: {
        'Authorization': 'Token $authToken', // Include the token in the header
      },
    );
    if (response.statusCode == 200) {
      setState(() {
        history = jsonDecode(response.body);
      });
    } else {
      // Handle error (e.g., show a message to the user)
      print('Failed to fetch history: ${response.statusCode}');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Color(0xFF2A2D3E),
        title: Text('History'),
      ),
      body: history.isEmpty
          ? Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: history.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(
                    'Location: (${history[index]['latitude']}, ${history[index]['longitude']})',
                    style: TextStyle(color: Colors.white),
                  ),
                  subtitle: Text(
                    'Time: ${history[index]['timestamp']}',
                    style: TextStyle(color: Colors.grey),
                  ),
                );
              },
            ),
    );
  }
}