import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../theme_provider.dart';
import 'package:google_fonts/google_fonts.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Drawer(
      backgroundColor: theme.scaffoldBackgroundColor,
      child: SafeArea(
        child: ListView(
          padding: EdgeInsets.all(20),
          children: [
            Text(
              'waste@earn',
              style: GoogleFonts.poppins(
                fontWeight: FontWeight.w700,
                fontSize: 28,
                color: theme.textTheme.bodyLarge?.color,
              ),
            ),
            SizedBox(height: 20),
            Container(
              decoration: BoxDecoration(
                color: theme.colorScheme.surface,
                borderRadius: BorderRadius.circular(50),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Expanded(
                    child: GestureDetector(
                      onTap: () => themeProvider.toggleTheme(false),
                      child: Container(
                        padding: EdgeInsets.symmetric(vertical: 10),
                        decoration: !themeProvider.isDarkMode
                            ? BoxDecoration(
                                color: theme.scaffoldBackgroundColor,
                                borderRadius: BorderRadius.circular(50),
                                border: Border.all(color: Colors.grey[300]!)
                              )
                            : null,
                        child: Icon(
                          Icons.light_mode,
                          color: !themeProvider.isDarkMode ? Color(0xFF00C89C) : Colors.grey,
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    child: GestureDetector(
                      onTap: () => themeProvider.toggleTheme(true),
                      child: Container(
                        padding: EdgeInsets.symmetric(vertical: 10),
                        decoration: themeProvider.isDarkMode
                            ? BoxDecoration(
                                color: Color(0xFF00C89C),
                                borderRadius: BorderRadius.circular(50),
                              )
                            : null,
                        child: Icon(
                          Icons.dark_mode,
                          color: themeProvider.isDarkMode ? Colors.white : Colors.grey,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 20),
            Divider(),
            _buildDrawerItem(context, Icons.home_outlined, 'Home', () => Navigator.pop(context)),
            _buildDrawerItem(context, Icons.search, 'Seeks', () {}),
            _buildDrawerItem(context, Icons.chat_bubble_outline, 'Chats', () {}),
            _buildDrawerItem(context, Icons.feedback_outlined, 'Feedback', () {}),
            Divider(),
            _buildDrawerItem(context, Icons.camera_alt_outlined, 'Follow Us!', () {}), // Placeholder for Instagram
            _buildDrawerItem(context, Icons.article_outlined, 'User Agreement', () {}),
            _buildDrawerItem(context, Icons.logout, 'Logout', () {}),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawerItem(BuildContext context, IconData icon, String title, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: Theme.of(context).textTheme.bodyLarge?.color),
      title: Text(
        title,
        style: Theme.of(context).textTheme.bodyLarge?.copyWith(fontWeight: FontWeight.w500),
      ),
      onTap: onTap,
      contentPadding: EdgeInsets.symmetric(horizontal: 4),
    );
  }
}