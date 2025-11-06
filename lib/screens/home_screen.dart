import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../../widgets/product_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'waste@earn',
          style: GoogleFonts.poppins(fontWeight: FontWeight.w700, fontSize: 24),
        ),
        centerTitle: false,
        actions: [
          IconButton(
            icon: Icon(Icons.bookmark_border, size: 28),
            onPressed: () {
              // Handle bookmark button press
            },
          ),
          SizedBox(width: 8),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        children: [
          // Search Bar
          SizedBox(height: 16),
          TextField(
            decoration: InputDecoration(
              hintText: 'Search for anything',
              hintStyle: TextStyle(color: Colors.grey[600]),
              prefixIcon: Icon(Icons.search, color: Colors.grey[600]),
              filled: true,
              fillColor: Theme.of(context).brightness == Brightness.light 
                  ? Colors.grey[100] 
                  : Theme.of(context).colorScheme.surface,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide.none,
              ),
              contentPadding: EdgeInsets.symmetric(vertical: 14),
            ),
          ),
          SizedBox(height: 16),

          // Filter and Sort
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Icon(Icons.filter_list),
                  SizedBox(width: 4),
                  Text('Filter', style: TextStyle(fontSize: 16)),
                ],
              ),
              Row(
                children: [
                  Text('Sort By', style: TextStyle(fontSize: 16)),
                  Icon(Icons.swap_vert),
                ],
              ),
            ],
          ),
          SizedBox(height: 16),

          // Product List
          ProductCard(
            imagePath: 'https://placehold.co/600x400/EEE/31343C?text=Product+Image',
            title: 'MG996R Servos (360deg)',
            description: 'Bought from robu, never used.',
            price: '₹270/-',
            seller: 'Wahld MH S',
            tags: ['Fresh', 'Other'],
            remaining: 3,
          ),
          SizedBox(height: 16),
          // Add more ProductCard widgets here
        ],
      ),
    );
  }
}