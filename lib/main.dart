import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'login_screen.dart';
import 'fyp_screen.dart';
import 'business_feed_screen.dart';
import 'inbox_screen.dart';
import 'profile_screen.dart';
import 'upload_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  await Supabase.initialize(
    url: 'https://ayudmmrznwyzgygimjyk.supabase.co',
    anonKey: 'sb_publishable_m8RdYupfB259VqwSSGoTcg_lgv0NpcQ', // Make sure your key is here
  );

  runApp(const GambiaDiscover());
}

class GambiaDiscover extends StatelessWidget {
  const GambiaDiscover({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bantaba',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Colors.black,
        primaryColor: Colors.white,
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.black,
          foregroundColor: Colors.white,
        ),
      ),
      home: const HomeScreen(), 
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedTab = 0;

  // We will wire this list up to the Save button later
  List<Map<String, dynamic>> _savedBusinesses = [];

  // The list of screens - 4 tabs now
  final List<Widget> _screens = [
    const FYPScreen(),          
    const BusinessFeedScreen(), 
    const InboxScreen(savedBusinesses: []), 
    const ProfileScreen(),      
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: _screens[_selectedTab],

      bottomNavigationBar: BottomAppBar(
        color: const Color(0xFF1E1E1E), // Light black
        elevation: 10,
        child: SizedBox(
          height: 60,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              // 1. Content
              _NavBarItem(
                icon: Icons.play_circle,
                label: 'Content',
                isSelected: _selectedTab == 0,
                onTap: () => setState(() => _selectedTab = 0),
              ),
              // 2. Business
              _NavBarItem(
                icon: Icons.store,
                label: 'Business',
                isSelected: _selectedTab == 1,
                onTap: () => setState(() => _selectedTab = 1),
              ),
              
              // 3. THE MIDDLE UPLOAD BUTTON
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => const UploadScreen()),
                  );
                },
                child: Container(
                  width: 50,
                  height: 50,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(Icons.add, color: Colors.black, size: 30),
                ),
              ),

              // 4. Inbox
              _NavBarItem(
                icon: Icons.message,
                label: 'Inbox',
                isSelected: _selectedTab == 2,
                onTap: () => setState(() => _selectedTab = 2),
              ),
              // 5. Profile
              _NavBarItem(
                icon: Icons.person,
                label: 'Profile',
                isSelected: _selectedTab == 3,
                onTap: () => setState(() => _selectedTab = 3),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _NavBarItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _NavBarItem({
    required this.icon,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = isSelected ? Colors.white : Colors.grey;
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: color, size: 26),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(color: color, fontSize: 10, fontWeight: FontWeight.bold),
          ),
        ],
      ),
    );
  }
}