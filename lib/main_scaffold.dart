import 'package:flutter/material.dart';
import 'package:waste_at_earn_app/screens/rewards_screen.dart';
import 'screens/home_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/search_screen.dart';
import 'screens/add_post_screen.dart';

class MainScaffold extends StatefulWidget {
  const MainScaffold({super.key});

  @override
  State<MainScaffold> createState() => _MainScaffoldState();
}

class _MainScaffoldState extends State<MainScaffold> {
  int _selectedIndex = 0;

  // Define the pages
  final List<Widget> _pages = [
    const HomeScreen(),
    const SearchScreen(),
    const AddPostScreen(), // This is just a placeholder in the list
    const RewardsScreen(),
    const ProfileScreen(),
  ];

  void _onItemTapped(int index) {
    // The "Add" button is at index 2, handle it separately
    if (index == 2) {
      // Show a modal bottom sheet or navigate to a new screen
      Navigator.push(
          context, MaterialPageRoute(builder: (context) => const AddPostScreen()));
    } else {
      setState(() {
        _selectedIndex = index;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDarkMode = Theme.of(context).brightness == Brightness.dark;

    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          border: Border(
            // Use a slightly more subtle border for dark mode
            top: BorderSide(color: isDarkMode ? Colors.grey[800]! : Colors.grey[300]!, width: 0.5),
          ),
        ),
        child: BottomNavigationBar(
          // --- STYLE CHANGES ARE HERE ---
          // Set the background color for the whole bar
          backgroundColor: isDarkMode ? Colors.black : Colors.grey[900], 
          
          // This is essential for 5 items to show labels
          type: BottomNavigationBarType.fixed, 
          
          // Color for the ACTIVE icon and label
          selectedItemColor: Colors.amber,      
          
          // Color for the INACTIVE icon and label
          unselectedItemColor: Colors.grey[400], 
          
          // Makes sure labels ("Home", "Search", etc.) are always visible
          showUnselectedLabels: true,           
          // --- END OF STYLE CHANGES ---

          items: <BottomNavigationBarItem>[
            const BottomNavigationBarItem(
              // No 'color:' needed here anymore
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home),
              label: 'Home',
            ),
            const BottomNavigationBarItem(
              // No 'color:' needed here anymore
              icon: Icon(Icons.search_outlined),
              activeIcon: Icon(Icons.search),
              label: 'Search',
            ),
            BottomNavigationBarItem(
              icon: Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.primary,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.add, color: Colors.white),
              ),
              label: 'Add',
            ),
            const BottomNavigationBarItem(
              // No 'color:' needed here anymore
              icon: Icon(Icons.redeem_outlined),
              activeIcon: Icon(Icons.redeem),
              label: 'Rewards',
            ),
            const BottomNavigationBarItem(
              // No 'color:' needed here anymore
              icon: Icon(Icons.person_outline),
              activeIcon: Icon(Icons.person),
              label: 'Profile',
            ),
          ],
          currentIndex: _selectedIndex,
          onTap: _onItemTapped,
          elevation: 0,
        ),
      ),
    );
  }
}