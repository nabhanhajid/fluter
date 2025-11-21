import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/user_provider.dart';
import 'sign_in_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = Provider.of<UserProvider>(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(children: [
          CircleAvatar(radius: 40, child: Text(user.name != null ? user.name![0].toUpperCase() : 'U')),
          const SizedBox(height: 12),
          Text(user.name ?? 'Guest', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 6),
          Text(user.email ?? 'Not logged in'),
          const SizedBox(height: 24),
          ElevatedButton.icon(
            onPressed: () async {
              await user.logout();
              Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => const SignInScreen()));
            },
            icon: const Icon(Icons.logout),
            label: const Text('Logout'),
            style: ElevatedButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
          ),
          const SizedBox(height: 8),
          SwitchListTile(
            title: const Text('Dark Mode (optional)'),
            value: false,
            onChanged: (v) {
              // Optional: implement dark mode toggle via Provider or ThemeMode
              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Dark mode toggle (not implemented)')));
            },
          )
        ]),
      ),
    );
  }
}
