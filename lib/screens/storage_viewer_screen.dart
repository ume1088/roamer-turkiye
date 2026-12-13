import 'package:flutter/material.dart';

import '../models/destination.dart';
import '../services/storage_service.dart';
import '../theme.dart';

/// Shows what the app displays (favourites) next to the raw data that is
/// saved in local storage (SharedPreferences). Used as persistence evidence.
class StorageViewerScreen extends StatefulWidget {
  const StorageViewerScreen({super.key});

  @override
  State<StorageViewerScreen> createState() => _StorageViewerScreenState();
}

class _StorageViewerScreenState extends State<StorageViewerScreen> {
  Map<String, Object> _raw = {};
  List<Destination> _favourites = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final raw = await StorageService.getAllRaw();
    final ids = await StorageService.getFavourites();
    if (!mounted) return;
    setState(() {
      _raw = raw;
      _favourites = destinations.where((d) => ids.contains(d.id)).toList();
      _loading = false;
    });
  }

  /// Hides saved passwords so they do not appear in screenshots.
  String _display(Object value) {
    return value
        .toString()
        .replaceAll(RegExp(r'"password":"[^"]*"'), '"password":"****"');
  }

  Widget _section(String title, Widget child) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.champagne,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15),
          ),
          const SizedBox(height: 8),
          child,
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final keys = _raw.keys.toList()..sort();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Saved Data'),
        actions: [
          IconButton(icon: const Icon(Icons.refresh), onPressed: _load),
        ],
      ),
      body: _loading
          ? const Center(child: CircularProgressIndicator())
          : ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _section(
                  'In the app: My Favourites (${_favourites.length})',
                  _favourites.isEmpty
                      ? const Text('No favourites saved yet.')
                      : Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: _favourites
                              .map((d) => Text('• ${d.name} (${d.location})'))
                              .toList(),
                        ),
                ),
                _section(
                  'In local storage: SharedPreferences (${keys.length} keys)',
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: keys.map((key) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              key,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                                color: AppColors.burgundy,
                              ),
                            ),
                            Text(
                              _display(_raw[key]!),
                              style: const TextStyle(
                                fontFamily: 'monospace',
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ],
            ),
    );
  }
}
