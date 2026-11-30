import 'package:flutter/material.dart';

class ContinueReadingSection extends StatelessWidget {
  const ContinueReadingSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 14,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // SECTION HEADING
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Row(
                children: [
                  Icon(
                    Icons.menu_book_rounded,
                    color: Color(0xFFD77BE8),
                    size: 22,
                  ),
                  SizedBox(width: 8),
                  Text(
                    'Continue Reading',
                    style: TextStyle(
                      fontSize: 20,
                      fontFamily: 'serif',
                      color: Color(0xFFF5E7F4),
                    ),
                  ),
                ],
              ),
              const Text(
                'View All ›',
                style: TextStyle(
                  fontSize: 12,
                  color: Color(0xFFDAB1E1),
                ),
              ),
            ],
          ),

          const SizedBox(height: 12),

          // BOOK CARD
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFF241329),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: const Color(0xFF75457D),
              ),
            ),
            child: Row(
              children: [
                // Book cover
                ClipRRect(
                  borderRadius: BorderRadius.circular(10),
                  child: Image.asset(
                    'assets/images/crimson_throne.png',
                    width: 80,
                    height: 110,
                    fit: BoxFit.cover,
                  ),
                ),

                const SizedBox(width: 14),

                // Book details
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'The Crimson Throne',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 17,
                          fontFamily: 'serif',
                          color: Color(0xFFF5E7F4),
                        ),
                      ),

                      SizedBox(height: 12),

                      Text(
                        'Ch. 128 / 256',
                        style: TextStyle(
                          fontSize: 12,
                          color: Color(0xFFCCB1D1),
                        ),
                      ),

                      SizedBox(height: 12),

                      Row(
                        children: [
                          Expanded(
                            child: LinearProgressIndicator(
                              value: 0.5,
                              minHeight: 5,
                              backgroundColor: Color(0xFF49304E),
                              valueColor: AlwaysStoppedAnimation<Color>(
                                Color(0xFFD77BE8),
                              ),
                              borderRadius: BorderRadius.all(
                                Radius.circular(10),
                              ),
                            ),
                          ),
                          SizedBox(width: 8),
                          Text(
                            '50%',
                            style: TextStyle(
                              fontSize: 12,
                              color: Color(0xFFF5E7F4),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(width: 10),

                // Continue reading button (UI only)
                Container(
                  width: 42,
                  height: 42,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: const Color(0xFF633269),
                    border: Border.all(
                      color: const Color(0xFFD77BE8),
                    ),
                  ),
                  child: const Icon(
                    Icons.play_arrow_rounded,
                    color: Colors.white,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}