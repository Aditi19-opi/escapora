
import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class AppSearchBar extends StatefulWidget {
  final String hintText;

  final double horizontalPadding;
  final double verticalPadding;

  final ValueChanged<String>? onChanged;
  final ValueChanged<String>? onSubmitted;

  const AppSearchBar({
    super.key,
    required this.hintText,
    this.horizontalPadding = 16,
    this.verticalPadding = 10,
    this.onChanged,
    this.onSubmitted,
  });

  @override
  State<AppSearchBar> createState() => _AppSearchBarState();
}

class _AppSearchBarState extends State<AppSearchBar> {
  late final TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  bool _hasText = false;

  void _handleChanged(String value) {
    setState(() {
      _hasText = value.isNotEmpty;
    });
    widget.onChanged?.call(value);
  }

  void _clearSearch() {
    _controller.clear();

    setState(() {
      _hasText = false;
    });

    widget.onChanged?.call('');
  }
  
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: widget.horizontalPadding,
        vertical: widget.verticalPadding,
      ),
      child: Container(
        height: 48,
        decoration: BoxDecoration(
          color: AppColors.surfaceInput.withValues(alpha: 0.92),
          borderRadius: BorderRadius.circular(AppLayout.controlRadius),
          border: Border.all(
            color: AppColors.borderMedium.withValues(alpha: 0.75),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.26),
              blurRadius: 14,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: TextField(
          controller: _controller,
          cursorColor: AppColors.accentBright,
          textAlignVertical: TextAlignVertical.center,
          textInputAction: TextInputAction.search,
          onChanged: _handleChanged,
          onSubmitted: widget.onSubmitted,
          style: const TextStyle(
            color: AppColors.textPrimary,
            fontSize: 13.5,
          ),
          decoration: InputDecoration(
            isDense: true,
            hintText: widget.hintText,
            hintStyle: const TextStyle(
              color: AppColors.textMuted,
              fontSize: 13,
            ),
            prefixIcon: const Padding(
              padding: EdgeInsets.only(left: 14, right: 10),
              child: Icon(
                Icons.search_rounded,
                color: AppColors.accentBright,
                size: 20,
              ),
            ),
            prefixIconConstraints: const BoxConstraints(
              minWidth: 44,
              minHeight: 48,
            ),
            suffixIcon: _hasText
                ? IconButton(
                    onPressed: _clearSearch,
                    icon: const Icon(
                      Icons.close_rounded,
                      color: AppColors.textMuted,
                      size: 18,
                    ),
                  )
                : null,
            border: InputBorder.none,
            contentPadding: const EdgeInsets.only(right: 16),
          ),
        ),
      ),
    );
  }
}
