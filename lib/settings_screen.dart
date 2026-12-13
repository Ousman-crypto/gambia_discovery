import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'login_screen.dart'; // You need this to redirect to login after logout

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  // Function to open WhatsApp for Customer Care
  Future<void> _contactSupport() async {
    final Uri whatsappUrl = Uri.parse('https://wa.me/2201234567?text=Hello%20Bantaba%20Support,%20I%20need%20help.');
    if (!await launchUrl(whatsappUrl)) {
      throw Exception('Could not launch WhatsApp');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('Settings'),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      body: ListView(
        children: [
          const SizedBox(height: 10),
          // Account Section
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Text('Account', style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
          ),
          ListTile(
            leading: const Icon(Icons.person, color: Colors.white),
            title: const Text('Edit Profile', style: TextStyle(color: Colors.white)),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
            onTap: () {},
          ),
          ListTile(
            leading: const Icon(Icons.lock, color: Colors.white),
            title: const Text('Change Password', style: TextStyle(color: Colors.white)),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
            onTap: () {},
          ),
          const Divider(color: Colors.grey),
          
          // Customer Care Section
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
            child: Text('Support', style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
          ),
          ListTile(
            leading: const Icon(Icons.support_agent, color: Colors.green),
            title: const Text('Customer Care (WhatsApp)', style: TextStyle(color: Colors.white)),
            subtitle: const Text('Chat with our support team', style: TextStyle(color: Colors.grey)),
            onTap: _contactSupport,
          ),
          ListTile(
            leading: const Icon(Icons.info_outline, color: Colors.white),
            title: const Text('About Bantaba', style: TextStyle(color: Colors.white)),
            subtitle: const Text('Version 1.0.0', style: TextStyle(color: Colors.grey)),
            onTap: () {},
          ),
          const Divider(color: Colors.grey),
          
          // Logout Section
                // Logout Section
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: const Text('Log Out', style: TextStyle(color: Colors.red)),
            onTap: () async {
              // 1. Sign out from Supabase
              await Supabase.instance.client.auth.signOut();
              
              // 2. Redirect to Login Screen and clear navigation history
              if (context.mounted) {
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (context) => const LoginScreen()),
                  (Route<dynamic> route) => false,
                );
              }
            },
          ),
        ],
      ),
    );
  }
}