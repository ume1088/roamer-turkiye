import 'package:flutter/material.dart';

import '../models/destination.dart';
import '../services/storage_service.dart';
import '../services/weather_service.dart';
import '../theme.dart';
import '../widgets/destination_image.dart';

class DetailScreen extends StatefulWidget {
  final Destination destination;

  const DetailScreen({super.key, required this.destination});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  bool _isFavourite = false;
  late Future<Weather> _weatherFuture;

  @override
  void initState() {
    super.initState();
    _loadFavourite();
    _loadWeather();
  }

  /// Checks local storage to see if this place is already saved.
  Future<void> _loadFavourite() async {
    final ids = await StorageService.getFavourites();
    if (!mounted) return;
    setState(() => _isFavourite = ids.contains(widget.destination.id));
  }

  /// Starts the API request (also used by the Try again button).
  void _loadWeather() {
    _weatherFuture = WeatherService.fetch(
      widget.destination.latitude,
      widget.destination.longitude,
    );
  }

  Future<void> _toggleFavourite() async {
    final nowFavourite =
        await StorageService.toggleFavourite(widget.destination.id);
    if (!mounted) return;
    setState(() => _isFavourite = nowFavourite);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          nowFavourite ? 'Added to favourites' : 'Removed from favourites',
        ),
      ),
    );
  }

  /// Round white button placed over the photo.
  Widget _circleButton(IconData icon, VoidCallback onPressed) {
    return Material(
      color: const Color(0xE6FFFFFF),
      shape: const CircleBorder(),
      child: IconButton(
        icon: Icon(icon, color: AppColors.burgundy),
        onPressed: onPressed,
      ),
    );
  }

  Widget _weatherCard(Widget child) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.champagne,
        borderRadius: BorderRadius.circular(16),
      ),
      child: child,
    );
  }

  /// Shows loading, error (with retry) or the weather data.
  Widget _buildWeather() {
    return FutureBuilder<Weather>(
      future: _weatherFuture,
      builder: (context, snapshot) {
        if (snapshot.connectionState != ConnectionState.done) {
          return _weatherCard(
            const Row(
              children: [
                SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                ),
                SizedBox(width: 12),
                Text('Loading weather...'),
              ],
            ),
          );
        }

        if (snapshot.hasError) {
          return _weatherCard(
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Weather unavailable. Please check your internet connection.',
                ),
                TextButton(
                  onPressed: () => setState(_loadWeather),
                  child: const Text('Try again'),
                ),
              ],
            ),
          );
        }

        final weather = snapshot.data!;
        return _weatherCard(
          Row(
            children: [
              const Icon(
                Icons.wb_sunny_outlined,
                size: 36,
                color: AppColors.burgundy,
              ),
              const SizedBox(width: 14),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${weather.temperature.round()}°C · ${weather.description}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text('Wind ${weather.windSpeed.round()} km/h'),
                ],
              ),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final d = widget.destination;

    return Scaffold(
      body: Stack(
        children: [
          // Big cover photo
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: 320,
            child: DestinationImage(wikiTitle: d.wikiTitle, height: 320),
          ),
          // Scrolling content with rounded top corners over the photo
          SingleChildScrollView(
            child: Column(
              children: [
                const SizedBox(height: 290),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
                  decoration: const BoxDecoration(
                    color: AppColors.ivory,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(30),
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        d.name,
                        style: const TextStyle(
                          fontFamily: 'serif',
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(
                            Icons.location_on,
                            size: 18,
                            color: AppColors.burgundy,
                          ),
                          const SizedBox(width: 4),
                          Expanded(
                            child: Text(
                              d.location,
                              style: const TextStyle(color: AppColors.rose),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Text(d.description, style: const TextStyle(height: 1.5)),
                      const SizedBox(height: 20),
                      const Text(
                        'Highlights',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      ...d.attractions.map(
                        (a) => Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          child: Row(
                            children: [
                              const Icon(
                                Icons.check_circle,
                                size: 18,
                                color: AppColors.burgundy,
                              ),
                              const SizedBox(width: 8),
                              Expanded(child: Text(a)),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        'Current weather',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 8),
                      _buildWeather(),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Back and heart buttons over the photo
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _circleButton(Icons.arrow_back, () => Navigator.pop(context)),
                  _circleButton(
                    _isFavourite ? Icons.favorite : Icons.favorite_border,
                    _toggleFavourite,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        color: AppColors.ivory,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
            child: ElevatedButton.icon(
              onPressed: _toggleFavourite,
              icon: Icon(_isFavourite ? Icons.favorite : Icons.favorite_border),
              label: Text(
                _isFavourite ? 'Saved to Favourites' : 'Save to Favourites',
              ),
            ),
          ),
        ),
      ),
    );
  }
}
