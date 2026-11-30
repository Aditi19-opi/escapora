import 'package:flutter/material.dart';

class RecentUpdatesSection extends StatelessWidget {
  const RecentUpdatesSection({super.key});

  @override
  Widget build(BuildContext context) {
    final books = [
      {
        'title': 'Crimson Throne',
        'image': 'assets/images/bound_by_fate.png',
      },
      {
        'title': 'Shadows of Veyla',
        'image': 'assets/images/shadows_of_veyla.png',
      },
      {
        'title': 'Sword of Fate',
        'image': 'assets/images/throned_vows.png',
      },
    ];

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Row(
                children: [
                  Icon(
                    Icons.auto_awesome,
                    color: Color(0xFFD77BE8),
                    size: 21,
                  ),
                  SizedBox(width: 8),
                  Text(
                    'Recent Read',
                    style: TextStyle(
                      fontSize: 20,
                      fontFamily: 'serif',
                      color: Color(0xFFF5E7F4),
                    ),
                  ),
                ],
              ),
              Text(
                'View All ›',
                style: TextStyle(
                  fontSize: 12,
                  color: Color(0xFFDAB1E1),
                ),
              ),
            ],
          ),
          const SizedBox(
            height: 14,
          ),
          SizedBox(
            height: 245,
            child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: books.length,
                itemBuilder: (context, index) {
                  final book = books[index];

                  return Container(
                    width: 135,
                    margin: EdgeInsets.only(right: 14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.asset(
                            book['image']!,
                            height: 185,
                            width: 135,
                            fit: BoxFit.cover,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          book['title']!,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFFF5E7F4),
                          ),
                        ),
                        const SizedBox(height: 4),
                      ],
                    ),
                  );
                }),
          )
        ],
      ),
    );
  }
}
