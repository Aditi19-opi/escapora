import 'package:flutter/material.dart';

class ScreenHeader extends StatelessWidget {
  final String title;
  final String subtitle;

  const ScreenHeader({super.key, required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 16, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          // ShaderMask(
          //   blendMode: BlendMode.srcIn,
          //   shaderCallback: (bounds) => const LinearGradient(
          //     begin: Alignment.topLeft,
          //     end: Alignment.bottomRight,
          //     colors: [
          //       Color.fromARGB(255, 111, 101, 121),
          //       Color(0xFFFFFFFF), // Crisp white highlight at the top
          //       Color.fromARGB(255, 143, 123, 163), // Warm champagne-white transition
          //     ],
          //   ).createShader(
          //     Rect.fromLTWH(0, 0, bounds.width, bounds.height),
          //   ),
             Text(
              title,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: 'Serif',
                fontSize: 35,
                height: 1.1,
                color: Color(0xFFB3A6C4)// Must be non-transparent for srcIn
              ),
            ),
          // ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: TextStyle(
              color: Color(0xFFBBA3C3),
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}
