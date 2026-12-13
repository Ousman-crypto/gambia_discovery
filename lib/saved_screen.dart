import 'package:flutter/material.dart';
import 'api_service.dart';
import 'business_profile_screen.dart';

class SavedScreen extends StatelessWidget {
  final List<Map<String, dynamic>> savedBusinesses;

  const SavedScreen({super.key, required this.savedBusinesses});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        title: const Text('Saved Businesses'),
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
      ),
      body: savedBusinesses.isEmpty
          ? const Center(
              child: Text('No saved businesses yet.', style: TextStyle(color: Colors.grey)),
            )
          : ListView.builder(
              itemCount: savedBusinesses.length,
              itemBuilder: (context, index) {
                final business = savedBusinesses[index];
                return ListTile(
                  leading: CircleAvatar(
                    backgroundImage: business['image_url'] != null
                        ? NetworkImage(ApiService.getOptimizedImage(business['image_url'], width: 100))
                        : null,
                    child: business['image_url'] == null ? const Icon(Icons.store) : null,
                  ),
                  title: Text(business['name'], style: const TextStyle(color: Colors.white)),
                  subtitle: Text(business['category'] ?? '', style: const TextStyle(color: Colors.grey)),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => BusinessProfileScreen(business: business)),
                    );
                  },
                );
              },
            ),
    );
  }
}