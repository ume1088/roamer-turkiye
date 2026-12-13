import 'package:flutter/material.dart';

import '../theme.dart';

/// The Roamer Türkiye logo (icon + name). Used in the home app bar
/// and on the login and sign-up screens.
class AppLogo extends StatelessWidget {
  final double size;

  const AppLogo({super.key, this.size = 22});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(Icons.flight_takeoff, color: AppColors.burgundy, size: size + 2),
        const SizedBox(width: 8),
        Flexible(
          child: Text(
            'Roamer Türkiye',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              fontFamily: 'serif',
              fontSize: size,
              fontWeight: FontWeight.bold,
              color: AppColors.burgundy,
            ),
          ),
        ),
      ],
    );
  }
}
