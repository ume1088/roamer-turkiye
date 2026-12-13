import 'dart:convert';

import 'package:http/http.dart' as http;

/// Finds a photo for a place using the free Wikipedia REST API
/// (no API key needed). Images come from Wikipedia / Wikimedia Commons.
class WikiImageService {
  static const String userAgent = 'RoamerTurkiye/1.0 (student capstone project)';

  // Remembers URLs we already found so we do not ask the API again.
  static final Map<String, String> _urls = {};

  /// Returns an image URL for a Wikipedia article title, or null if
  /// nothing could be loaded (no internet, no image, API error).
  static Future<String?> imageUrl(String title) async {
    final cached = _urls[title];
    if (cached != null) return cached;

    try {
      final uri = Uri.parse(
        'https://en.wikipedia.org/api/rest_v1/page/summary/'
        '${Uri.encodeComponent(title)}',
      );
      final response = await http
          .get(uri, headers: {'User-Agent': userAgent})
          .timeout(const Duration(seconds: 10));
      if (response.statusCode != 200) return null;

      final data = jsonDecode(response.body) as Map<String, dynamic>;
      final thumb = (data['thumbnail'] as Map?)?['source'] as String?;
      if (thumb == null) return null;

      // Use a bigger version of the picture when the original is large enough.
      final original = data['originalimage'] as Map?;
      final width = (original?['width'] as num?)?.toInt() ?? 0;
      final String url;
      if (width >= 960) {
        url = thumb.replaceFirst(RegExp(r'/\d+px-'), '/960px-');
      } else {
        url = (original?['source'] as String?) ?? thumb;
      }

      _urls[title] = url;
      return url;
    } catch (_) {
      return null;
    }
  }
}
