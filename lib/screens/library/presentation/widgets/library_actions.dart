import 'package:flutter/material.dart';

import '../../../../shared/theme/app_theme.dart';
import '../../../../shared/widgets/app_search_bar.dart';

class LibraryActions extends StatelessWidget {
  final VoidCallback onAddTap;
  final ValueChanged<String> onSearchChanged;

  const LibraryActions(
      {super.key, required this.onAddTap, required this.onSearchChanged});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppLayout.horizontalPadding,
      ),
      child: Row(
        children: [
          Expanded(
            child: AppSearchBar(
              hintText: 'Search in your library...',
              horizontalPadding: 0,
              verticalPadding: 0,
              onChanged: onSearchChanged,
            ),
          ),
          const SizedBox(width: 10),
          Container(
            height: 48,
            width: 48,
            decoration: AppDecorations.actionSquareButton(),
            child: IconButton(
              onPressed: onAddTap,
              style: IconButton.styleFrom(
                backgroundColor: Colors.transparent,
                foregroundColor: AppColors.accentBright,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(AppLayout.controlRadius),
                ),
              ),
              icon: const Icon(
                Icons.add_rounded,
                size: 24,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
