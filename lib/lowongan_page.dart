import 'package:flutter/material.dart';

class LowonganPage extends StatelessWidget {
  const LowonganPage({super.key});

  final List<Map<String, String>> lowonganList = const [
    {
      'posisi': 'Staff IT',
      'perusahaan': 'PT Maju Jaya',
      'lokasi': 'Soreang',
      'tipe': 'Full-time'
    },
    {
      'posisi': 'Admin Gudang',
      'perusahaan': 'CV Sumber Rejeki',
      'lokasi': 'Cileunyi',
      'tipe': 'Kontrak'
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Daftar Lowongan Pekerjaan'),
      ),
      body: ListView.builder(
        itemCount: lowonganList.length,
        itemBuilder: (context, index) {
          final item = lowonganList[index];
          return Card(
            margin: const EdgeInsets.all(8),
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    item['posisi']!,
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  Text(item['perusahaan']!),
                  Text('Lokasi: ${item['lokasi']}'),
                  Text('Tipe: ${item['tipe']}'),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
