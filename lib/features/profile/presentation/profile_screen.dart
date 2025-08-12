import 'package:flutter/material.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          CircleAvatar(radius: 40, child: Text('GP')),
          SizedBox(height: 12),
          Text(
            'Alex',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700),
          ),
          SizedBox(height: 24),
          ListTile(
            leading: Icon(Icons.favorite_border),
            title: Text('Favorites'),
          ),
          ListTile(
            leading: Icon(Icons.check_circle_outline),
            title: Text('Visited'),
          ),
          ListTile(leading: Icon(Icons.bookmark_border), title: Text('Wanted')),
          ListTile(
            leading: Icon(Icons.settings_outlined),
            title: Text('Settings'),
          ),
        ],
      ),
    );
  }
}
