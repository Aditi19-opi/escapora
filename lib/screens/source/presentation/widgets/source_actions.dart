import 'package:flutter/material.dart';

import '../../../../shared/theme/app_theme.dart';
import '../../../../shared/widgets/app_search_bar.dart';

class SourceActions extends StatelessWidget {
  final VoidCallback onAddTap;

  const SourceActions({super.key, required this.onAddTap});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppLayout.horizontalPadding,
      ),
      child: Row(
        children: [
          const Expanded(
            child: AppSearchBar(
              hintText: 'Search sources...',
              horizontalPadding: 0,
              verticalPadding: 0,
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
