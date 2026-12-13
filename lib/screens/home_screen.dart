import 'package:flutter/material.dart';

import '../models/destination.dart';
import '../services/storage_service.dart';
import '../theme.dart';
import '../widgets/app_logo.dart';
import '../widgets/destination_image.dart';
import 'detail_screen.dart';
import 'favourites_screen.dart';
import 'login_screen.dart';
import 'notifications_screen.dart';
import 'profile_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  static const List<String> _categories = [
    'All',
    'Cities',
    'Historical',
    'Nature',
    'Beaches',
    'Shopping',
  ];

  String _name = '';
  String _email = '';
  String _category = 'All';
  String _query = '';
  List<String> _favourites = [];
  int _reminderCount = 0;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  /// Reads the user, favourites and reminders from local storage.
  Future<void> _loadData() async {
    final user = await StorageService.currentUser();
    final favourites = await StorageService.getFavourites();
    final reminders = await StorageService.getReminders();
    if (!mounted) return;
    setState(() {
      _name = (user?['username'] ?? '') as String;
      _email = (user?['email'] ?? '') as String;
      _favourites = favourites;
      _reminderCount = reminders.length;
    });
  }

  String _greeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Good morning,';
    if (hour < 18) return 'Good afternoon,';
    return 'Good evening,';
  }

  /// Places that match the chosen category and the search text.
  List<Destination> get _filtered {
    final q = _query.trim().toLowerCase();
    return destinations.where((d) {
      final matchesCategory = _category == 'All' || d.category == _category;
      final matchesQuery = q.isEmpty ||
          d.name.toLowerCase().contains(q) ||
          d.location.toLowerCase().contains(q);
      return matchesCategory && matchesQuery;
    }).toList();
  }

  Future<void> _openPage(Widget page) async {
    await Navigator.push(context, MaterialPageRoute(builder: (_) => page));
    _loadData();
  }

  Future<void> _toggleFavourite(Destination d) async {
    await StorageService.toggleFavourite(d.id);
    _loadData();
  }

  Future<void> _signOut() async {
    await StorageService.logout();
    if (!mounted) return;
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (route) => false,
    );
  }

  /// The settings menu that opens from the hamburger icon.
  Widget _buildDrawer() {
    return Drawer(
      backgroundColor: AppColors.ivory,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          UserAccountsDrawerHeader(
            decoration: const BoxDecoration(color: AppColors.burgundy),
            accountName: Text(_name),
            accountEmail: Text(_email),
            currentAccountPicture: CircleAvatar(
              backgroundColor: AppColors.champagne,
              child: Text(
                _name.isEmpty ? '?' : _name[0].toUpperCase(),
                style: const TextStyle(
                  fontSize: 28,
                  color: AppColors.burgundy,
                ),
              ),
            ),
          ),
          ListTile(
            leading: const Icon(Icons.settings_outlined),
            title: const Text('Settings'),
            onTap: () {
              Navigator.pop(context);
              _openPage(const SettingsScreen());
            },
          ),
          ListTile(
            leading: const Icon(Icons.favorite_border),
            title: const Text('My Favourites'),
            onTap: () {
              Navigator.pop(context);
              _openPage(const FavouritesScreen());
            },
          ),
          ListTile(
            leading: const Icon(Icons.person_outline),
            title: const Text('Personal Info'),
            onTap: () {
              Navigator.pop(context);
              _openPage(const ProfileScreen());
            },
          ),
          ListTile(
            leading: const Icon(Icons.notifications_none),
            title: const Text('Notifications'),
            onTap: () {
              Navigator.pop(context);
              _openPage(const NotificationsScreen());
            },
          ),
          const Divider(),
          ListTile(
            leading: const Icon(Icons.logout),
            title: const Text('Sign Out'),
            onTap: _signOut,
          ),
        ],
      ),
    );
  }

  Widget _buildStat(IconData icon, String value, String label) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: const [
            BoxShadow(
              color: Color(0x14000000),
              blurRadius: 8,
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          children: [
            Icon(icon, color: AppColors.burgundy),
            const SizedBox(height: 4),
            Text(
              value,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text(
              label,
              style: const TextStyle(fontSize: 12, color: AppColors.rose),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildChips() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: _categories.map((c) {
          final selected = c == _category;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ChoiceChip(
              label: Text(c),
              selected: selected,
              showCheckmark: false,
              selectedColor: AppColors.burgundy,
              backgroundColor: Colors.white,
              labelStyle: TextStyle(
                color: selected ? Colors.white : AppColors.charcoal,
              ),
              onSelected: (_) => setState(() => _category = c),
            ),
          );
        }).toList(),
      ),
    );
  }

  /// One photo card: tap opens details, heart saves it to favourites.
  Widget _buildCard(Destination d) {
    final isFav = _favourites.contains(d.id);

    return GestureDetector(
      onTap: () => _openPage(DetailScreen(destination: d)),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Stack(
          fit: StackFit.expand,
          children: [
            DestinationImage(wikiTitle: d.wikiTitle, height: double.infinity),
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [Colors.transparent, Color(0xB3000000)],
                  stops: [0.5, 1.0],
                ),
              ),
            ),
            Positioned(
              top: 8,
              right: 8,
              child: GestureDetector(
                onTap: () => _toggleFavourite(d),
                child: CircleAvatar(
                  radius: 16,
                  backgroundColor: const Color(0xE6FFFFFF),
                  child: Icon(
                    isFav ? Icons.favorite : Icons.favorite_border,
                    size: 18,
                    color: AppColors.burgundy,
                  ),
                ),
              ),
            ),
            Positioned(
              left: 12,
              right: 44,
              bottom: 12,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    d.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                      fontSize: 15,
                    ),
                  ),
                  Text(
                    d.location,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: Colors.white70, fontSize: 12),
                  ),
                ],
              ),
            ),
            // Arrow icon: shows the card opens a detail screen.
            const Positioned(
              right: 10,
              bottom: 12,
              child: CircleAvatar(
                radius: 14,
                backgroundColor: AppColors.burgundy,
                child: Icon(Icons.arrow_forward, size: 16, color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final places = _filtered;

    return Scaffold(
      appBar: AppBar(
        title: const AppLogo(size: 18),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none),
            onPressed: () => _openPage(const NotificationsScreen()),
          ),
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            onPressed: () => _openPage(const SettingsScreen()),
          ),
        ],
      ),
      drawer: _buildDrawer(), // gives the hamburger icon automatically
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            _greeting(),
            style: const TextStyle(color: AppColors.rose, fontSize: 15),
          ),
          Text(
            _name.isEmpty ? 'Traveller' : _name,
            style: const TextStyle(
              fontFamily: 'serif',
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: AppColors.charcoal,
            ),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              _buildStat(Icons.favorite, '${_favourites.length}', 'Saved'),
              const SizedBox(width: 12),
              _buildStat(Icons.place, '${destinations.length}', 'Places'),
              const SizedBox(width: 12),
              _buildStat(Icons.alarm, '$_reminderCount', 'Reminders'),
            ],
          ),
          const SizedBox(height: 20),
          TextField(
            onChanged: (value) => setState(() => _query = value),
            decoration: const InputDecoration(
              hintText: 'Search destinations...',
              prefixIcon: Icon(Icons.search),
            ),
          ),
          const SizedBox(height: 12),
          _buildChips(),
          const SizedBox(height: 16),
          const Text(
            'Explore Türkiye',
            style: TextStyle(
              fontFamily: 'serif',
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 12),
          if (places.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 32),
              child: Center(
                child: Text(
                  'No places match your search.',
                  style: TextStyle(color: AppColors.rose),
                ),
              ),
            )
          else
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: places.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 0.85,
              ),
              itemBuilder: (context, index) => _buildCard(places[index]),
            ),
        ],
      ),
    );
  }
}
