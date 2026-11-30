import 'package:flutter/material.dart';

import '../../../../shared/widgets/app_search_bar.dart';

class LibraryActions extends StatelessWidget {
  final VoidCallback onAddTap;

  const LibraryActions({super.key, required this.onAddTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
              child: AppSearchBar(
            hintText: 'Search in your library...',
            showFilter: false,
            horizontalPadding: 0,
            verticalPadding: 0,
          )),
          const SizedBox(
            width: 10,
          ),
          SizedBox(
            height: 48,
            width: 48,
            child: IconButton(
                onPressed: onAddTap,
                style: IconButton.styleFrom(
                  backgroundColor: const Color(0xFF48234F),
                  foregroundColor: const Color(0xFFFFB8FF),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                    side: const BorderSide(
                      color: Color(0xFF784781),
                      width: 0.8,
                    ),
                  ),
                ),
                icon: const Icon(
                  Icons.add_rounded,
                  size: 26,
                )),
          )
        ],
      ),
    );
  }
}
