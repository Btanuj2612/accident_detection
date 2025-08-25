import 'package:flutter/material.dart';
import 'emergency_button.dart';
import 'emergency_contacts.dart';
import 'hospital_list.dart';
import 'speed_tracker.dart';
import 'history.dart';
import 'map_widget.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Accident Detection',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: const Color(0xFF2A2D3E), // Dark background
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const DashboardScreen(),
        '/emergency_contacts': (context) =>  EmergencyContactsScreen(),
        '/hospitals': (context) => HospitalListScreen(),
        '/speed': (context) =>  SpeedTrackerScreen(),
        '/history': (context) =>  HistoryScreen(),
        // Add other screens if needed
      },
    );
  }
}

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF2A2D3E),
        elevation: 0,
        title: const Text('Dashboard'),
      ),
      drawer: Drawer(
        child: Container(
          color: Colors.grey[300],
          child: ListView(
            padding: EdgeInsets.zero,
            children: [
              const DrawerHeader(
                decoration: BoxDecoration(
                  color: Colors.red,
                ),
                child: Text(
                  'ALERT SYSTEM',
                  style: TextStyle(color: Colors.white, fontSize: 24),
                ),
              ),
              ListTile(
                title: const Text('Dashboard'),
                onTap: () {
                  Navigator.pushNamed(context, '/');
                },
              ),
              ListTile(
                title: const Text('Emergency Contacts'),
                onTap: () {
                  Navigator.pushNamed(context, '/emergency_contacts');
                },
              ),
              ListTile(
                title: const Text('Hospitals'),
                onTap: () {
                  Navigator.pushNamed(context, '/hospitals');
                },
              ),
              ListTile(
                title: const Text('Speed Tracker'),
                onTap: () {
                  Navigator.pushNamed(context, '/speed');
                },
              ),
              ListTile(
                title: const Text('History'),
                onTap: () {
                  Navigator.pushNamed(context, '/history');
                },
              ),
              ListTile(
                title: const Text('About Us'),
                onTap: () {
                  // Optional: Show About dialog
                },
              ),
            ],
          ),
        ),
      ),
      body: Column(
        children:  [
          Expanded(child: MapWidget()),
          EmergencyButton(),
        ],
      ),
    );
  }
}
