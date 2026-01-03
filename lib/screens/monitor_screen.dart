import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:http/http.dart' as http;

class MonitorScreen extends StatefulWidget {
  const MonitorScreen({super.key});

  @override
  State<MonitorScreen> createState() => _MonitorScreenState();
}

class _MonitorScreenState extends State<MonitorScreen> {
  String device = 'Loading...';
  String os = 'Loading...';
  String ip = 'Loading...';

  @override
  void initState() {
    super.initState();
    loadInfo();
  }

  Future<void> loadInfo() async {
    final info = DeviceInfoPlugin();
    final android = await info.androidInfo;

    final response = await http.get(
      Uri.parse('https://api.ipify.org?format=json'),
    );

    setState(() {
      device = android.model;
      os = android.version.release;
      ip = jsonDecode(response.body)['ip'];
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        card('Device Model', device),
        card('OS Version', os),
        card('Public IP', ip),
        const SizedBox(height: 20),
        const Text(
          'Security Tips',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        ...[
          'Use strong passwords',
          'Enable two-factor authentication',
          'Avoid public Wi-Fi',
          'Keep apps updated',
          'Lock your phone'
        ].map(
          (tip) => ListTile(
            leading: const Icon(Icons.security),
            title: Text(tip),
          ),
        )
      ],
    );
  }

  Widget card(String title, String value) {
    return Card(
      child: ListTile(
        title: Text(title),
        subtitle: Text(value),
      ),
    );
  }
}
