import 'package:flutter/material.dart';
import 'api_service.dart';
import 'business_profile_screen.dart';
import 'creator_profile_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _searchController = TextEditingController();
  late Future<List<dynamic>> _allBusinessesFuture;
  List<dynamic> _searchResults = [];
  bool _isSearching = false;

  @override
  void initState() {
    super.initState();
    _allBusinessesFuture = ApiService.getBusinesses();
  }

  void _runFilter(String enteredKeyword) {
    if (enteredKeyword.isEmpty) {
      setState(() {
        _searchResults = [];
        _isSearching = false;
      });
      return;
    }

    setState(() {
      _isSearching = true;
    });

    _allBusinessesFuture.then((allBusinesses) {
      final results = allBusinesses.where((business) {
        final name = (business['name'] ?? '').toString().toLowerCase();
        final category = (business['category'] ?? '').toString().toLowerCase();
        final location = (business['location'] ?? '').toString().toLowerCase();
        final query = enteredKeyword.toLowerCase();
        
        return name.contains(query) || category.contains(query) || location.contains(query);
      }).toList();

      setState(() {
        _searchResults = results;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    // ADDED Material widget here to fix the red screen error
    return Material(
      color: Colors.black,
      child: Scaffold(
        backgroundColor: Colors.black,
        appBar: AppBar(
          backgroundColor: Colors.black,
          foregroundColor: Colors.white,
          title: TextField(
            controller: _searchController,
            onChanged: _runFilter,
            style: const TextStyle(color: Colors.white),
            decoration: const InputDecoration(
              hintText: 'Search businesses, categories, locations...',
              hintStyle: TextStyle(color: Colors.grey),
              border: InputBorder.none,
              icon: Icon(Icons.search, color: Colors.white),
            ),
          ),
          actions: [
            if (_searchController.text.isNotEmpty)
              IconButton(
                icon: const Icon(Icons.clear, color: Colors.white),
                onPressed: () {
                  _searchController.clear();
                  _runFilter('');
                },
              ),
          ],
        ),
        body: !_isSearching
            ? const Center(
                child: Text(
                  'Search for a business\nby name, category, or location.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey, fontSize: 16),
                ),
              )
            : _searchResults.isEmpty
                ? const Center(
                    child: Text('No businesses found.', style: TextStyle(color: Colors.grey)),
                  )
                : ListView.builder(
                    itemCount: _searchResults.length,
                    itemBuilder: (context, index) {
                      final business = _searchResults[index];
                      final isBusiness = business['role'] == 'business';
                      
                      return ListTile(
                        leading: CircleAvatar(
                          backgroundColor: Colors.grey.shade800,
                          backgroundImage: business['image_url'] != null
                              ? NetworkImage(ApiService.getOptimizedImage(business['image_url'].toString().split(',').first, width: 100))
                              : null,
                          child: business['image_url'] == null 
                              ? const Icon(Icons.store, color: Colors.white) 
                              : null,
                        ),
                        title: Text(business['name'] ?? 'Unknown', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                        subtitle: Text(
                          isBusiness 
                            ? '${business['category']} • ${business['location']}'
                            : 'Content Creator',
                          style: const TextStyle(color: Colors.grey),
                        ),
                        onTap: () {
                          if (isBusiness) {
                            Navigator.push(context, MaterialPageRoute(builder: (context) => BusinessProfileScreen(business: business)));
                          } else {
                            Navigator.push(context, MaterialPageRoute(builder: (context) => CreatorProfileScreen(creator: business)));
                          }
                        },
                      );
                    },
                  ),
      ),
    );
  }
}