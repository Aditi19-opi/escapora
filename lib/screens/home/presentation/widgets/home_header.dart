import 'package:flutter/material.dart';

class HomeHeader extends StatelessWidget {
  final bool hasBooks;

  const HomeHeader({
    super.key,
    required this.hasBooks,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 120,
      width: double.infinity,
      child: Stack(
        children: [
          // Background image
          // if (hasBooks)
          //   Positioned.fill(
          //     child: Image.asset(
          //       'assets/images/empty_portal.png',
          //       fit: BoxFit.cover,
          //     ),
          //   ),

          // Header content
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 16, 16, 0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Logo and tagline
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Transform.translate(
                        offset: const Offset(-23, 0),
                        child: Image.asset(
                          'assets/images/logo.png',
                          width: 220,
                          height: 67,
                          fit: BoxFit.contain,
                          alignment: Alignment.centerLeft,
                        ),
                      ),
                      // const SizedBox(height: 4),
                      const Text(
                        'REALITY ENDS. STORIES BEGIN.',
                        style: TextStyle(
                          fontSize: 9,
                          letterSpacing: 1.5,
                          color: Color(0xFFE6CBE5),
                          fontFamily: 'serif',
                          shadows: [
                            Shadow(
                              color: Color(0xAAAD4BBF),
                              blurRadius: 18,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                // Notification and profile
                // Row(
                //   mainAxisSize: MainAxisSize.min,
                //   children: [
                //     IconButton(
                //       onPressed: () {},
                //       icon: const Icon(
                //         Icons.notifications_none_rounded,
                //         color: Color(0xFFF5DDF4),
                //         size: 24,
                //       ),
                //     ),
                //   ],
                // ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
