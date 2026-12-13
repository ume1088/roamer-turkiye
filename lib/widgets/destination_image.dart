import 'package:flutter/material.dart';

import '../services/wiki_image_service.dart';
import '../theme.dart';

/// Shows a destination photo fetched from the Wikipedia API.
/// While loading, or if the photo cannot be loaded, a soft placeholder
/// is shown so the screen never breaks.
class DestinationImage extends StatefulWidget {
  final String wikiTitle;
  final double height;
  final double? width;
  final BorderRadius radius;

  const DestinationImage({
    super.key,
    required this.wikiTitle,
    required this.height,
    this.width,
    this.radius = BorderRadius.zero,
  });

  @override
  State<DestinationImage> createState() => _DestinationImageState();
}

class _DestinationImageState extends State<DestinationImage> {
  late Future<String?> _urlFuture;

  @override
  void initState() {
    super.initState();
    _urlFuture = WikiImageService.imageUrl(widget.wikiTitle);
  }

  Widget _placeholder({bool loading = false}) {
    return Container(
      color: AppColors.beige,
      child: Center(
        child: loading
            ? const SizedBox(
                height: 22,
                width: 22,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  color: AppColors.rose,
                ),
              )
            : const Icon(Icons.landscape, color: AppColors.rose, size: 36),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: widget.radius,
      child: SizedBox(
        height: widget.height,
        width: widget.width ?? double.infinity,
        child: FutureBuilder<String?>(
          future: _urlFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState != ConnectionState.done) {
              return _placeholder(loading: true);
            }
            final url = snapshot.data;
            if (url == null) return _placeholder();

            return Image.network(
              url,
              fit: BoxFit.cover,
              headers: const {'User-Agent': WikiImageService.userAgent},
              loadingBuilder: (context, child, progress) {
                return progress == null ? child : _placeholder(loading: true);
              },
              errorBuilder: (context, error, stackTrace) => _placeholder(),
            );
          },
        ),
      ),
    );
  }
}
