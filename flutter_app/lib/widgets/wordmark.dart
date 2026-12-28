import 'package:flutter/material.dart';

import '../theme.dart';

/// The SairKarLo wordmark as text: bold emerald lettering with the "i"
/// picked out in amber, echoing the yellow dot over the "i" in the logo.
class SairKarLoWordmark extends StatelessWidget {
  const SairKarLoWordmark({super.key, this.fontSize = 24, this.onDark = false});

  final double fontSize;

  /// Use white lettering when placed on a dark/gradient background.
  final bool onDark;

  @override
  Widget build(BuildContext context) {
    final Color main = onDark ? Colors.white : AppColors.deepGreen;
    final TextStyle base = TextStyle(
      fontSize: fontSize,
      fontWeight: FontWeight.w800,
      letterSpacing: -0.5,
      color: main,
    );
    return RichText(
      text: TextSpan(
        style: base,
        children: <TextSpan>[
          const TextSpan(text: 'Sa'),
          TextSpan(
            text: 'i',
            style: base.copyWith(color: AppColors.amber),
          ),
          const TextSpan(text: 'rKarLo'),
        ],
      ),
    );
  }
}
