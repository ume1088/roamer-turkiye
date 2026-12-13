import 'package:flutter/material.dart';

import '../models/destination.dart';
import '../services/storage_service.dart';
import '../theme.dart';
import '../widgets/destination_image.dart';
import 'detail_screen.dart';

class FavouritesScreen extends StatefulWidget {
  const FavouritesScreen({super.key});

  @override
  State<FavouritesScreen> createState() => _FavouritesScreenState();
}

class _FavouritesScreenState extends State<FavouritesScreen> {
  List<Destination> _items = [];
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _load();
  }

  /// Loads saved ids from local storage and finds the matching places.
  Future<void> _load() async {
    final ids = await StorageService.getFavourites();
    if (!mounted) return;
    setState(() {
      _items = destinations.where((d) => ids.contains(d.id)).toList();
      _loading = false;
    });
  }

  Future<void> _remove(Destination d) async {
    await StorageService.toggleFavourite(d.id);
    _load();
  }

  @override
  Widget build(BuildContext context) {
    Widget body;

    if (_loading) {
      body = const Center(child: CircularProgressIndicator());
    } else if (_items.isEmpty) {
      body = const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'No favourites yet.\nTap the heart on a destination to save it.',
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.rose, fontSize: 16),
          ),
        ),
      );
    } else {
      body = ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _items.length,
        itemBuilder: (context, index) {
          final d = _items[index];
          return Card(
            color: Colors.white,
            margin: const EdgeInsets.only(bottom: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(16),
            ),
            child: ListTile(
              leading: DestinationImage(
                wikiTitle: d.wikiTitle,
                height: 56,
                width: 56,
                radius: BorderRadius.circular(12),
              ),
              title: Text(
                d.name,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(d.location),
              trailing: IconButton(
                icon: const Icon(Icons.favorite, color: AppColors.burgundy),
                onPressed: () => _remove(d),
              ),
              onTap: () async {
                await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DetailScreen(destination: d),
                  ),
                );
                _load();
              },
            ),
          );
        },
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('My Favourites')),
      body: body,
    );
  }
}
