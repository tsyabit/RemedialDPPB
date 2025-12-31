import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profil')),
      body: Column(
        children: [
          const SizedBox(height: 20),
          const CircleAvatar(
            radius: 50,
            child: Icon(Icons.person, size: 50),
          ),
          const SizedBox(height: 10),
          const Text('Sabit Mugni',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const Text('tsyabitmughni@gmail.com'),
          const Text('NIM: 707012400028'),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              Navigator.pushNamed(context, '/settings');
            },
            child: const Text('Pengaturan'),
          ),
        ],
      ),
    );
  }
}
