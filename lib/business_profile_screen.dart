import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'api_service.dart';

class BusinessProfileScreen extends StatefulWidget {
  final Map<String, dynamic> business;

  const BusinessProfileScreen({super.key, required this.business});

  @override
  State<BusinessProfileScreen> createState() => _BusinessProfileScreenState();
}

class _BusinessProfileScreenState extends State<BusinessProfileScreen> {
  late Future<List<dynamic>> _businessPostsFuture;

  @override
  void initState() {
    super.initState();
    _businessPostsFuture = ApiService.getBusinesses();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        title: Text(widget.business['name'] ?? 'Business Profile'),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Cover Image
            if (widget.business['image_url'] != null)
              Image.network(
                ApiService.getOptimizedImage(widget.business['image_url'], width: 1080),
                width: double.infinity,
                height: 250,
                fit: BoxFit.cover,
              ),
            
            const SizedBox(height: 16),
            
            // Business Info
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              widget.business['name'] ?? 'Unknown Business',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 26,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              widget.business['category'] ?? '',
                              style: const TextStyle(
                                color: Colors.grey,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      // THE FOLLOW BUTTON
                      ElevatedButton(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('You followed ${widget.business['name']}!')),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: Colors.black,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                        ),
                        child: const Text('Follow', style: TextStyle(fontWeight: FontWeight.bold)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      const Icon(Icons.location_on, color: Colors.grey, size: 20),
                      const SizedBox(width: 8),
                      Text(
                        widget.business['location'] ?? 'Unknown Location',
                        style: const TextStyle(color: Colors.grey, fontSize: 16),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'About',
                    style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    widget.business['description'] ?? 'No description provided.',
                    style: const TextStyle(color: Colors.white70, fontSize: 16, height: 1.5),
                  ),
                  const SizedBox(height: 24),
                  
                  // PRODUCTS / CONTENT GRID HEADER
                  const Text(
                    'Products & Videos',
                    style: TextStyle(color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                ],
              ),
            ),

            // THE REAL CONTENT GRID
            FutureBuilder<List<dynamic>>(
              future: _businessPostsFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Padding(
                    padding: EdgeInsets.all(20.0),
                    child: Center(child: CircularProgressIndicator(color: Colors.white)),
                  );
                }
                
                if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Padding(
                    padding: EdgeInsets.all(20.0),
                    child: Center(child: Text('No products posted yet.', style: TextStyle(color: Colors.grey))),
                  );
                }

                // Filter to show only this business's posts
                final allPosts = snapshot.data!;
                final myPosts = allPosts.where((post) => 
                  post['name'] == widget.business['name'] && post['role'] == 'business'
                ).toList();

                if (myPosts.isEmpty) {
                  return const Padding(
                    padding: EdgeInsets.all(20.0),
                    child: Center(child: Text('No products posted yet.', style: TextStyle(color: Colors.grey))),
                  );
                }

                return GridView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(), // Allows scrolling inside the main page
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 3,
                    crossAxisSpacing: 8,
                    mainAxisSpacing: 8,
                    childAspectRatio: 0.75,
                  ),
                  itemCount: myPosts.length, 
                  itemBuilder: (context, index) {
                    final post = myPosts[index];
                    return Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        image: post['image_url'] != null
                            ? DecorationImage(
                                image: NetworkImage(ApiService.getOptimizedImage(post['image_url'], width: 300)),
                                fit: BoxFit.cover,
                              )
                            : null,
                        color: post['image_url'] == null ? const Color(0xFF1E1E1E) : null,
                      ),
                      child: post['image_url'] == null 
                          ? const Center(child: Icon(Icons.image, color: Colors.white38, size: 30))
                          : null,
                    );
                  },
                );
              },
            ),
            
            const SizedBox(height: 40), // Bottom padding
          ],
        ),
      ),
      
      // WhatsApp Button at the bottom
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: ElevatedButton.icon(
            onPressed: () async {
              final phone = widget.business['whatsapp'] ?? '';
              if (phone.isEmpty) return;
              
              final String message = 'Hello ${widget.business['name']}, I found your business on Bantaba!';
              final Uri url = Uri.parse('https://wa.me/$phone?text=${Uri.encodeComponent(message)}');
              
              if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Could not open WhatsApp')),
                );
              }
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.white,
              foregroundColor: Colors.black,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            ),
            icon: const Icon(Icons.chat_bubble_outline),
            label: const Text(
              'Message on WhatsApp',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
          ),
        ),
      ),
    );
  }
}