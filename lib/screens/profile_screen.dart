import 'package:flutter/material.dart';

import '../data/countries.dart';
import '../services/storage_service.dart';
import '../theme.dart';

/// Settings screen: edit the saved profile.
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _emailController = TextEditingController();
  final _countryController = TextEditingController();
  List<String> _favourites = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  @override
  void dispose() {
    _usernameController.dispose();
    _emailController.dispose();
    _countryController.dispose();
    super.dispose();
  }

  /// Fills the form from local storage.
  Future<void> _load() async {
    final user = await StorageService.currentUser();
    final favourites = await StorageService.getFavourites();
    if (!mounted) return;
    setState(() {
      _usernameController.text = (user?['username'] ?? '') as String;
      _emailController.text = (user?['email'] ?? '') as String;
      _countryController.text = (user?['country'] ?? '') as String;
      _favourites = favourites;
      _loading = false;
    });
  }

  /// Opens a scrolling list of countries and puts the chosen one in the field.
  Future<void> _pickCountry() async {
    final selected = await showModalBottomSheet<String>(
      context: context,
      builder: (context) {
        return ListView.builder(
          itemCount: countryNames.length,
          itemBuilder: (context, index) {
            return ListTile(
              title: Text(countryNames[index]),
              onTap: () => Navigator.pop(context, countryNames[index]),
            );
          },
        );
      },
    );
    if (selected != null) {
      setState(() => _countryController.text = selected);
    }
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    await StorageService.updateProfile(
      username: _usernameController.text,
      country: _countryController.text,
    );
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Profile saved')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Personal Info')),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(20),
              children: [
                const Center(
                  child: CircleAvatar(
                    radius: 44,
                    backgroundColor: AppColors.champagne,
                    child: Icon(
                      Icons.person,
                      size: 48,
                      color: AppColors.burgundy,
                    ),
                  ),
                ),
                const SizedBox(height: 24),
                Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      TextFormField(
                        controller: _usernameController,
                        decoration: const InputDecoration(
                          labelText: 'Username',
                          prefixIcon: Icon(Icons.person_outline),
                        ),
                        validator: (value) {
                          if (value == null || value.trim().length < 3) {
                            return 'Username must be at least 3 characters';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _emailController,
                        enabled: false,
                        decoration: const InputDecoration(
                          labelText: 'Email Address',
                          prefixIcon: Icon(Icons.mail_outline),
                        ),
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _countryController,
                        readOnly: true,
                        onTap: _pickCountry,
                        decoration: const InputDecoration(
                          labelText: 'Country',
                          prefixIcon: Icon(Icons.public),
                          suffixIcon: Icon(Icons.arrow_drop_down),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: _save,
                  child: const Text('Update Profile'),
                ),
                const SizedBox(height: 28),
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: AppColors.champagne,
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'Saved on this device',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 6),
                      Text('Username: ${_usernameController.text}'),
                      Text('Email: ${_emailController.text}'),
                      Text('Country: ${_countryController.text}'),
                      Text('Favourites saved: ${_favourites.length}'),
                    ],
                  ),
                ),
              ],
            ),
    );
  }
}
