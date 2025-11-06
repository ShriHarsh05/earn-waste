import 'package:flutter/material.dart';
import '../widgets/app_drawer.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return DefaultTabController(
      length: 2,
      child: Scaffold(
        // We add the AppDrawer to this Scaffold
        drawer: const AppDrawer(),
        appBar: AppBar(
          // The leading hamburger icon will automatically open the drawer
          leading: Builder(
            builder: (context) {
              return IconButton(
                icon: Icon(Icons.menu),
                onPressed: () {
                  Scaffold.of(context).openDrawer();
                },
              );
            }
          ),
          actions: [
            IconButton(
              icon: Icon(Icons.edit_outlined),
              onPressed: () {
                // Handle edit profile
              },
            ),
          ],
        ),
        body: NestedScrollView(
          headerSliverBuilder: (context, innerBoxIsScrolled) {
            return [
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 50,
                        backgroundColor: theme.brightness == Brightness.light ? Colors.grey[300] : Colors.grey[700],
                        child: Icon(Icons.person, size: 60, color: Colors.grey[500]),
                      ),
                      SizedBox(height: 12),
                      Text(
                        'Paul Ayush Barun',
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _buildStatColumn('0', 'Ads'),
                          _buildStatColumn('0', 'Seeks'),
                        ],
                      ),
                      SizedBox(height: 20),
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
                        decoration: BoxDecoration(
                          color: theme.colorScheme.surface,
                          borderRadius: BorderRadius.circular(12),
                          border: theme.brightness == Brightness.light
                            ? Border.all(color: Colors.grey[200]!)
                            : null,
                        ),
                        child: Column(
                          children: [
                            Text('VIT Vellore', style: theme.textTheme.bodyLarge),
                            SizedBox(height: 4),
                            Text('Batch of 2022', style: theme.textTheme.bodyMedium),
                            SizedBox(height: 4),
                            Text('MH N', style: theme.textTheme.bodyMedium),
                          ],
                        ),
                      ),
                      SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
              SliverPersistentHeader(
                pinned: true,
                delegate: _SliverTabBarDelegate(
                  TabBar(
                    tabs: [
                      Tab(child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(Icons.sell_outlined), SizedBox(width: 8), Text('Selling')])),
                      Tab(child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(Icons.search), SizedBox(width: 8), Text('Seeking')])),
                    ],
                    labelColor: theme.brightness == Brightness.light ? Colors.black : Colors.white,
                    unselectedLabelColor: Colors.grey,
                    indicatorColor: theme.brightness == Brightness.light ? Colors.black : Colors.white,
                    indicatorWeight: 3,
                    labelStyle: TextStyle(fontWeight: FontWeight.w600, fontSize: 16),
                  ),
                ),
              ),
            ];
          },
          body: TabBarView(
            children: [
              _buildAdsPlaceholder(context, 'Selling'),
              _buildAdsPlaceholder(context, 'Seeking'),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildStatColumn(String value, String label) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(fontSize: 16, color: Colors.grey[600]),
        ),
      ],
    );
  }

  Widget _buildAdsPlaceholder(BuildContext context, String type) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.style_outlined, size: 80, color: Colors.grey[400]),
          SizedBox(height: 16),
          Text(
            'Your $type Ads will appear here!',
            style: TextStyle(fontSize: 18, color: Colors.grey[600]),
          ),
        ],
      ),
    );
  }
}

// Delegate for making the TabBar sticky
class _SliverTabBarDelegate extends SliverPersistentHeaderDelegate {
  _SliverTabBarDelegate(this._tabBar);

  final TabBar _tabBar;

  @override
  double get minExtent => _tabBar.preferredSize.height;
  @override
  double get maxExtent => _tabBar.preferredSize.height;

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return Container(
      color: Theme.of(context).scaffoldBackgroundColor, // Ensures it matches the background
      child: _tabBar,
    );
  }

  @override
  bool shouldRebuild(_SliverTabBarDelegate oldDelegate) {
    return false;
  }
}