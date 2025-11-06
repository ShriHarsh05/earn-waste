import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart'; // Make sure to add this to your pubspec.yaml

class RewardsScreen extends StatelessWidget {
  const RewardsScreen({super.key});

  // Helper function to show a reward dialog when an unlocked card is tapped
  void _showRewardDialog(BuildContext context, String title, String amount) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(title, textAlign: TextAlign.center),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              amount,
              style: GoogleFonts.poppins( // Using GoogleFonts for a specific style
                fontSize: 48,
                fontWeight: FontWeight.bold,
                color: Theme.of(context).colorScheme.primary,
              ),
            ),
            const SizedBox(height: 16),
            const Text('Added to your wallet!', textAlign: TextAlign.center),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Awesome!'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Rewards',
          style: GoogleFonts.poppins(
            fontWeight: FontWeight.bold,
            color: isDarkMode ? Colors.white : Colors.black,
          ),
        ),
        centerTitle: false,
        backgroundColor: Colors.transparent, // Make app bar transparent
        elevation: 0, // Remove shadow
        iconTheme: IconThemeData(
          color: isDarkMode ? Colors.white : Colors.black,
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // 1. Total Rewards Summary Card
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: theme.colorScheme.primary.withOpacity(0.15), // Slightly more opaque
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                children: [
                  Text(
                    'Total Rewards Earned',
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: theme.colorScheme.primary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '₹150', // Replace with dynamic value from your state/backend
                    style: GoogleFonts.poppins(
                      fontSize: 48,
                      fontWeight: FontWeight.w800,
                      color: theme.colorScheme.primary,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            // Section Title for Vouchers & Coupons
            Text(
              'Your Vouchers & Coupons',
              style: GoogleFonts.poppins(
                fontSize: 22,
                fontWeight: FontWeight.w600,
                color: isDarkMode ? Colors.white : Colors.black,
              ),
            ),
            const SizedBox(height: 16),

            // 2. Grid of Reward Cards (Scratch Card style)
            GridView.count(
              crossAxisCount: 3, // 3 cards per row
              crossAxisSpacing: 12, // Horizontal spacing
              mainAxisSpacing: 12, // Vertical spacing
              shrinkWrap: true, // Allows GridView inside SingleChildScrollView
              physics: const NeverScrollableScrollPhysics(), // Disables scrolling for the grid itself
              children: [
                // Example 1: Unlocked Reward (tap to reveal)
                _buildRewardCard(
                  context: context,
                  icon: Icons.card_giftcard,
                  title: 'Cashback',
                  subtitle: 'Tap to reveal',
                  color: theme.colorScheme.primary, // Using primary color for unlocked
                  onTap: () => _showRewardDialog(context, 'You won!', '₹10'),
                  textColor: Colors.white, // White text on primary background
                ),
                
                // Example 2: Locked Reward
                _buildRewardCard(
                  context: context,
                  icon: Icons.lock_outline,
                  title: 'Locked',
                  subtitle: 'Post 1 more item',
                  color: isDarkMode ? Colors.grey[800]! : Colors.grey[300]!, // Grey for locked
                  onTap: () {
                    // Optionally show a dialog: "Complete an action to unlock"
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Post 1 more item to unlock this reward!'))
                    );
                  }, 
                  textColor: isDarkMode ? Colors.white70 : Colors.black54, // Dim text for locked
                ),

                // Example 3: Another Unlocked Reward
                _buildRewardCard(
                  context: context,
                  icon: Icons.local_offer_outlined,
                  title: 'Voucher',
                  subtitle: 'Tap to reveal',
                  color: Colors.orange.shade700, // A different vibrant color
                  onTap: () => _showRewardDialog(context, 'You got a voucher!', '50% OFF'),
                  textColor: Colors.white,
                ),
                
                // Example 4: Already Revealed Reward (small amount)
                _buildRewardCard(
                  context: context,
                  icon: Icons.check_circle_outline,
                  title: '₹5',
                  subtitle: 'Won on Nov 4',
                  color: isDarkMode ? Colors.green.shade700 : Colors.green.shade500, // Green for revealed success
                  onTap: () {
                     ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('You already claimed ₹5 from this reward.'))
                    );
                  },
                  textColor: Colors.white,
                ),

                // Example 5: Another Locked Reward
                _buildRewardCard(
                  context: context,
                  icon: Icons.lock_outline,
                  title: 'Locked',
                  subtitle: 'Refer 1 friend',
                  color: isDarkMode ? Colors.grey[800]! : Colors.grey[300]!,
                  onTap: () {
                     ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Refer a friend to unlock this reward!'))
                    );
                  },
                  textColor: isDarkMode ? Colors.white70 : Colors.black54,
                ),
                
                // Example 6: "Better luck next time" (scratched and nothing won)
                _buildRewardCard(
                  context: context,
                  icon: Icons.sentiment_dissatisfied_outlined,
                  title: 'Scratched',
                  subtitle: 'Try again!',
                  color: isDarkMode ? Colors.grey[900]! : Colors.white, // White/dark grey for "empty" revealed
                  borderColor: isDarkMode ? Colors.grey[700]! : Colors.grey[400]!, // Border for empty revealed
                  onTap: () {
                     ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Better luck next time!'))
                    );
                  },
                  textColor: isDarkMode ? Colors.grey[500] : Colors.grey[700], // Dim text
                ),
                // Add more reward cards as needed...
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Helper Widget for building individual reward cards
  Widget _buildRewardCard({
    required BuildContext context,
    required IconData icon,
    required String title,
    required String subtitle,
    required Color color,
    required VoidCallback onTap,
    Color? textColor,
    Color? borderColor, // Added for "empty" revealed cards
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(16),
          border: borderColor != null
              ? Border.all(color: borderColor, width: 1.5)
              : null, // Apply border if provided
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Icon(icon, size: 40, color: textColor),
              const SizedBox(height: 8),
              Text(
                title,
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.bold,
                  color: textColor,
                  fontSize: 16,
                ),
                textAlign: TextAlign.center,
                maxLines: 1, // Prevent overflow
                overflow: TextOverflow.ellipsis,
              ),
              const SizedBox(height: 2),
              Text(
                subtitle,
                style: GoogleFonts.poppins(
                  color: textColor?.withOpacity(0.8), // Slightly dimmed subtitle
                  fontSize: 10,
                ),
                textAlign: TextAlign.center,
                maxLines: 1, // Prevent overflow
                overflow: TextOverflow.ellipsis,
              ),
            ],
          ),
        ),
      ),
    );
  }
}