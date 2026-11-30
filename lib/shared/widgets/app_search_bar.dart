import 'package:flutter/material.dart';
import 'package:novel_reader/screens/home/presentation/home_screen.dart';

class AppSearchBar extends StatelessWidget {
  final String hintText;
  final bool showFilter;
  final VoidCallback? onFilterTap;

  final double horizontalPadding;
  final double verticalPadding;

  const AppSearchBar({
    super.key,
    required this.hintText,
    this.showFilter = false,
    this.onFilterTap,
     this.horizontalPadding = 16,
    this.verticalPadding = 10,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:  EdgeInsets.symmetric(
        horizontal: horizontalPadding,
        vertical: verticalPadding,
      ),
      child: Container(
        height: 48,
        decoration: BoxDecoration(
          color: const Color(0xFF241729),
          borderRadius: BorderRadius.circular(30),
          border: Border.all(
            color: const Color(0xFF77467D),
            width: 1,
          ),
        ),
        child: TextField(
          style: const TextStyle(
            color: Color(0xFFF5E7F4),
            fontSize: 13,
          ),
          decoration: InputDecoration(
            hintText: hintText,
            hintStyle: const TextStyle(
              color: Color(0xFFBBA3C3),
              fontSize: 12,
            ),
            prefixIcon: const Icon(
              Icons.search,
              color: Color(0xFFE6C1EA),
              size: 22,
            ),
            suffixIcon: showFilter
                ? IconButton(
                    onPressed: onFilterTap,
                    icon: const Icon(
                      Icons.tune,
                      color: Color(0xFFE6C1EA),
                      size: 22,
                    ),
                  )
                : null,
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(
              vertical: 14,
            ),
          ),
        ),
      ),
    );
  }
}
