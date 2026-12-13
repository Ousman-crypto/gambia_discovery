import 'package:flutter/material.dart';
import 'api_service.dart';
import 'save_button.dart';
import 'comment_sheet.dart';
import 'creator_profile_screen.dart'; // Now links to Creator Profile!
import 'search_screen.dart';

class FYPScreen extends StatefulWidget {
  const FYPScreen({super.key});

  @override
  State<FYPScreen> createState() => _FYPScreenState();
}

class _FYPScreenState extends State<FYPScreen> {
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
          return Center(child: Text('Error: ${snapshot.error}', style: const TextStyle(color: Colors.white)));
        }

        if (!snapshot.hasData || snapshot.data!.isEmpty) {
          return const Center(
            child: Text(
              'No content yet.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 18, color: Colors.white),
            ),
          );
        }

        final allPosts = snapshot.data!;
        
        // FILTER: Only show 'user' posts in the content feed
        final contentPosts = allPosts.where((b) => b['role'] == 'user').toList();

        if (contentPosts.isEmpty) {
          return const Center(
            child: Text(
              'No content yet.\nBe the first to post!',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 18, color: Colors.white),
            ),
          );
        }

        return PageView.builder(
          scrollDirection: Axis.vertical,
          itemCount: contentPosts.length,
          itemBuilder: (context, index) {
            final post = contentPosts[index];
            return BusinessFeedCard(business: post);
          },
        );
      },
    );
  }
}

class BusinessFeedCard extends StatefulWidget {
  final Map<String, dynamic> business;

  const BusinessFeedCard({super.key, required this.business});

  @override
  State<BusinessFeedCard> createState() => _BusinessFeedCardState();
}

class _BusinessFeedCardState extends State<BusinessFeedCard> {
  bool isLiked = false;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Background Image or Dark Fallback
        Positioned.fill(
          child: widget.business['image_url'] != null
              ? Image.network(
                  ApiService.getOptimizedImage(widget.business['image_url'], width: 600),
                  fit: BoxFit.cover,
                )
              : Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Color(0xFF1E1E1E),
                        Colors.black,
                      ],
                    ),
                  ),
                ),
        ),

        // Dark Overlay
        Positioned.fill(
          child: Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.transparent,
                  Colors.black.withOpacity(0.8),
                ],
              ),
            ),
          ),
        ),

        // Top Right Actions (Search + Save)
        Positioned(
          top: 50,
          right: 16,
          child: Row(
            children: [
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const SearchScreen()),
                  );
                },
                child: Container(
                  padding: const EdgeInsets.all(8),
                  decoration: BoxDecoration(
                    color: Colors.black.withOpacity(0.5),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.search, color: Colors.white, size: 24),
                ),
              ),
              const SizedBox(width: 12),
              const SaveButton(),
            ],
          ),
        ),

        // Business info at bottom left
        Positioned(
          bottom: 40,
          left: 16,
          right: 80,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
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
                  // NOW GOES TO CREATOR PROFILE
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => CreatorProfileScreen(creator: widget.business),
                    ),
                  );
                },
                child: Text(
                  widget.business['name'] ?? 'Unknown User',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 4),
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

        // Action buttons on right side
        Positioned(
          bottom: 40,
          right: 16,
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
                          builder: (context) => CreatorProfileScreen(creator: widget.business),
                        ),
                      );
                    },
                    child: CircleAvatar(
                      radius: 26,
                      backgroundColor: Colors.white,
                      backgroundImage: widget.business['image_url'] != null
                          ? NetworkImage(ApiService.getOptimizedImage(widget.business['image_url'], width: 100))
                          : null,
                      child: widget.business['image_url'] == null
                          ? const Icon(Icons.person, color: Colors.black, size: 30)
                          : null,
                    ),
                  ),
                  
                  // The small + icon 
                  Positioned(
                    bottom: 0,
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => CreatorProfileScreen(creator: widget.business),
                          ),
                        );
                      },
                      child: Container(
                        decoration: const BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(Icons.add, color: Colors.white, size: 18),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              _ActionButton(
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
              
              _ActionButton(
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

              _ActionButton(
                icon: Icons.send, 
                color: Colors.white,
                label: 'Message',
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Direct messaging coming soon!')),
                  );
                },
              ),
              const SizedBox(height: 20),

              _ActionButton(
                icon: Icons.share,
                label: 'Share',
                onTap: () {},
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _ActionButton extends StatelessWidget {
  final IconData icon;
  final String label;
  final VoidCallback onTap;
  final Color color;

  const _ActionButton({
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
          Icon(icon, color: color, size: 32),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(color: Colors.white, fontSize: 12)),
        ],
      ),
    );
  }
}