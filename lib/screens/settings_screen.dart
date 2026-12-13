import 'package:flutter/material.dart';

import '../services/storage_service.dart';
import '../theme.dart';
import 'favourites_screen.dart';
import 'login_screen.dart';
import 'notifications_screen.dart';
import 'profile_screen.dart';
import 'storage_viewer_screen.dart';

/// Settings menu: one page that links to every settings screen.
class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  String _name = '';
  String _email = '';

  @override
  void initState() {
    super.initState();
    _loadUser();
  }

  Future<void> _loadUser() async {
    final user = await StorageService.currentUser();
    if (!mounted) return;
    setState(() {
      _name = (user?['username'] ?? '') as String;
      _email = (user?['email'] ?? '') as String;
    });
  }

  Future<void> _open(Widget page) async {
    await Navigator.push(context, MaterialPageRoute(builder: (_) => page));
    _loadUser(); // the name may have changed on the profile screen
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

  void _showAbout() {
    showAboutDialog(
      context: context,
      applicationName: 'Roamer Türkiye',
      applicationVersion: '1.0.0',
      applicationIcon: const Icon(
        Icons.flight_takeoff,
        color: AppColors.burgundy,
        size: 36,
      ),
      children: const [
        Text('Discover Türkiye. Plan Your Journey.'),
        SizedBox(height: 8),
        Text('Photos: Wikipedia / Wikimedia Commons.\nWeather: Open-Meteo.'),
      ],
    );
  }

  /// One row of the settings menu.
  Widget _tile(IconData icon, String title, VoidCallback onTap) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 10),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: ListTile(
        leading: Icon(icon, color: AppColors.burgundy),
        title: Text(title),
        trailing: const Icon(Icons.chevron_right, color: AppColors.rose),
        onTap: onTap,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Settings')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppColors.champagne,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: AppColors.burgundy,
                  child: Text(
                    _name.isEmpty ? '?' : _name[0].toUpperCase(),
                    style: const TextStyle(fontSize: 26, color: Colors.white),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        _name,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(_email),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          _tile(Icons.person_outline, 'Personal Info',
              () => _open(const ProfileScreen())),
          _tile(Icons.notifications_none, 'Notifications',
              () => _open(const NotificationsScreen())),
          _tile(Icons.favorite_border, 'My Favourites',
              () => _open(const FavouritesScreen())),
          _tile(Icons.storage_outlined, 'Saved Data (Local Storage)',
              () => _open(const StorageViewerScreen())),
          _tile(Icons.info_outline, 'About', _showAbout),
          _tile(Icons.logout, 'Sign Out', _signOut),
        ],
      ),
    );
  }
}
