import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';
import 'api_service.dart';
import 'comment_sheet.dart';
import 'business_profile_screen.dart';

class ProductsScreen extends StatefulWidget {
  const ProductsScreen({super.key});

  @override
  State<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends State<ProductsScreen> {
  late Future<List<dynamic>> _businessesFuture;

  @override
  void initState() {
    super.initState();
    _businessesFuture = ApiService.getBusinesses();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<List<dynamic>>(
      future: _businessesFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Center(
            child: CircularProgressIndicator(color: Colors.white),
          );
        }

        if (snapshot.hasError) {
          return Center(
            child: Text('Error: ${snapshot.error}', style: const TextStyle(color: Colors.white)),
          );
        }

        if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Center(
            child: Text('No businesses found.', style: TextStyle(color: Colors.white)),
          );
        }

        final allPosts = snapshot.data!;
        
        // FILTER: Only show 'business' posts in the business feed
        final businessPosts = allPosts.where((b) => b['role'] == 'business').toList();

        if (businessPosts.isEmpty) {
          return const Center(
            child: Text('No businesses found.', style: TextStyle(color: Colors.white)),
          );
        }
        
        return PageView.builder(
          scrollDirection: Axis.vertical,
          itemCount: businessPosts.length,
          itemBuilder: (context, index) {
            final business = businessPosts[index];
            return BusinessShortCard(business: business);
          },
        );
      },
    );
  }
}

class BusinessShortCard extends StatefulWidget {
  final Map<String, dynamic> business;

  const BusinessShortCard({super.key, required this.business});

  @override
  State<BusinessShortCard> createState() => _BusinessShortCardState();
}

class _BusinessShortCardState extends State<BusinessShortCard> {
  bool isLiked = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.black, 
      child: Stack(
        children: [
          // The Tall Rectangle Image
          Center(
            child: Container(
              width: double.infinity,
              margin: const EdgeInsets.only(top: 10, bottom: 10, right: 70),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                image: widget.business['image_url'] != null
                    ? DecorationImage(
                        image: NetworkImage(ApiService.getOptimizedImage(widget.business['image_url'], width: 600)),
                        fit: BoxFit.cover,
                      )
                    : null,
                color: widget.business['image_url'] == null ? const Color(0xFF1E1E1E) : null,
              ),
              child: Stack(
                children: [
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        borderRadius: const BorderRadius.vertical(bottom: Radius.circular(20)),
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            Colors.black.withOpacity(0.8),
                          ],
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          // THE FEATURED BADGE
                          if (widget.business['is_billboard'] == true)
                            Container(
                              margin: const EdgeInsets.only(bottom: 8),
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.amber, 
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: const Text(
                                'FEATURED',
                                style: TextStyle(color: Colors.black, fontSize: 10, fontWeight: FontWeight.bold),
                              ),
                            ),
                            
                          GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => BusinessProfileScreen(business: widget.business),
                                ),
                              );
                            },
                            child: Text(
                              widget.business['name'] ?? 'Unknown Business',
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            widget.business['category'] ?? '',
                            style: const TextStyle(
                              color: Colors.grey, 
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            widget.business['description'] ?? '',
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          // Side Action Buttons
          Positioned(
            bottom: 30,
            right: 12,
            child: Column(
              children: [
                // PROFILE AVATAR WITH TIKTOK PLUS ICON
                Stack(
                  alignment: Alignment.bottomCenter,
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => BusinessProfileScreen(business: widget.business),
                          ),
                        );
                      },
                      child: CircleAvatar(
                        radius: 24,
                        backgroundColor: Colors.white,
                        backgroundImage: widget.business['image_url'] != null
                            ? NetworkImage(ApiService.getOptimizedImage(widget.business['image_url'], width: 100))
                            : null,
                        child: widget.business['image_url'] == null
                            ? const Icon(Icons.store, color: Colors.black)
                            : null,
                      ),
                    ),
                    // The small + icon
                    Positioned(
                      bottom: 0,
                      child: GestureDetector(
                        onTap: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(content: Text('Followed ${widget.business['name']}!')),
                          );
                        },
                        child: Container(
                          decoration: const BoxDecoration(
                            color: Colors.red,
                            shape: BoxShape.circle,
                          ),
                          child: const Icon(Icons.add, color: Colors.white, size: 16),
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),

                // 1. LIKE
                _ShortActionButton(
                  icon: isLiked ? Icons.favorite : Icons.favorite_border,
                  color: isLiked ? Colors.white : Colors.grey,
                  label: 'Like',
                  onTap: () {
                    setState(() {
                      isLiked = !isLiked;
                    });
                  },
                ),
                const SizedBox(height: 20),
                
                // 2. COMMENT
                _ShortActionButton(
                  icon: Icons.comment,
                  label: 'Comment',
                  onTap: () {
                    showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      backgroundColor: Colors.transparent,
                      builder: (context) => CommentSheet(
                        businessId: widget.business['id'],
                      ),
                    );
                  },
                ),
                const SizedBox(height: 20),

                // 3. WHATSAPP
                _ShortActionButton(
                  icon: Icons.chat_bubble_outline, 
                  color: Colors.green, 
                  label: 'WhatsApp',
                  onTap: () async {
                    final phone = widget.business['whatsapp'] ?? '';
                    if (phone.isEmpty) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('No WhatsApp number provided.')),
                      );
                      return;
                    }
                    final String message = 'Hello ${widget.business['name']}, I found your business on Bantaba!';
                    final Uri url = Uri.parse('https://wa.me/$phone?text=${Uri.encodeComponent(message)}');
                    
                    if (!await launchUrl(url, mode: LaunchMode.externalApplication)) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Could not open WhatsApp')),
                      );
                    }
                  },
                ),
                const SizedBox(height: 20),

                // 4. SHARE
                _ShortActionButton(
                  icon: Icons.share,
                  label: 'Share',
                  onTap: () {},
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _ShortActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color color;

  const _ShortActionButton({
    required this.icon,
    required this.label,
    required this.onTap,
    this.color = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Icon(icon, color: color, size: 34),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(color: Colors.white, fontSize: 12),
          ),
        ],
      ),
    );
  }
}