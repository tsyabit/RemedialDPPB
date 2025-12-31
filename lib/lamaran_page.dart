import 'package:flutter/material.dart';

class LamaranPage extends StatelessWidget {
  const LamaranPage({super.key});

  final List<Map<String, String>> lamaranList = const [
    {
      'posisi': 'Staff IT',
      'perusahaan': 'PT Maju Jaya',
      'status': 'Diproses',
      'tanggal': '12-11-2025 08:30'
    },
    {
      'posisi': 'Admin Gudang',
      'perusahaan': 'CV Sumber Rejeki',
      'status': 'Diterima',
      'tanggal': '15-11-2025 09:00'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Riwayat Lamaran'),
      ),
      body: ListView.builder(
        itemCount: lamaranList.length,
        itemBuilder: (context, index) {
          final item = lamaranList[index];
          return ListTile(
            title: Text(item['posisi']!),
            subtitle: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(item['perusahaan']!),
                Text('Status: ${item['status']}'),
                Text(item['tanggal']!),
              ],
            ),
          );
        },
      ),
    );
  }
}
