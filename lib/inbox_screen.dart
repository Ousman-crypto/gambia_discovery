import 'package:flutter/material.dart';
import 'api_service.dart';
import 'business_profile_screen.dart';

class InboxScreen extends StatefulWidget {
  final List<Map<String, dynamic>> savedBusinesses;

  const InboxScreen({super.key, required this.savedBusinesses});

  @override
  State<InboxScreen> createState() => _InboxScreenState();
}

class _InboxScreenState extends State<InboxScreen> {
  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          backgroundColor: Colors.black,
          foregroundColor: Colors.white,
          title: const Text('Inbox', style: TextStyle(fontWeight: FontWeight.bold)),
          bottom: const TabBar(
            indicatorColor: Colors.white,
            labelColor: Colors.white,
            unselectedLabelColor: Colors.grey,
            tabs: [
              Tab(text: 'Saved'),
              Tab(text: 'Messages'),
            ],
          ),
        ),
        body: TabBarView(
          children: [
            // TAB 1: SAVED BUSINESSES
            widget.savedBusinesses.isEmpty
                ? const Center(
                    child: Text('No saved businesses yet.', style: TextStyle(color: Colors.grey)),
                  )
                : ListView.builder(
                    itemCount: widget.savedBusinesses.length,
                    itemBuilder: (context, index) {
                      final business = widget.savedBusinesses[index];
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
                  
            // TAB 2: MESSAGES
            const Center(
              child: Text(
                'No messages yet.\nWhen you contact a business, it will appear here.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey),
              ),
            ),
          ],
        ),
      ),
    );
  }
}