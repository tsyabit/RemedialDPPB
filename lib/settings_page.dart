import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool notifLowongan = true;
  bool darkMode = false;
  bool notifStatus = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Pengaturan')),
      body: Column(
        children: [
          SwitchListTile(
            title: const Text('Notifikasi Lowongan Baru'),
            value: notifLowongan,
            onChanged: (val) {
              setState(() {
                notifLowongan = val;
              });
            },
          ),
          SwitchListTile(
            title: const Text('Mode Gelap'),
            value: darkMode,
            onChanged: (val) {
              setState(() {
                darkMode = val;
              });
            },
          ),
          SwitchListTile(
            title: const Text('Notifikasi Status Lamaran'),
            value: notifStatus,
            onChanged: (val) {
              setState(() {
                notifStatus = val;
              });
            },
          ),
        ],
      ),
    );
  }
}
