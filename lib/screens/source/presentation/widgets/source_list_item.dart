
import 'package:flutter/material.dart';

import '../../data/models/source_model.dart';

class SourceListItem extends StatelessWidget {
  final SourceModel sourceData;
  final VoidCallback onTap;

  const SourceListItem({
    super.key,
    required this.sourceData,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(18),
        child: Ink(
          padding: const EdgeInsets.symmetric(
            horizontal: 14,
            vertical: 14,
          ),
          decoration: BoxDecoration(
            color: const Color(0xFF190E22),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: const Color(0xFF3A224B),
              width: 1,
            ),
          ),
          child: Row(
            children: [
              // Source icon
              Container(
                width: 46,
                height: 46,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(13),
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: sourceData.iconGradientColors,
                  ),
                ),
                child: Icon(
                  sourceData.icon,
                  color: Colors.white,
                  size: 24,
                ),
              ),

              const SizedBox(width: 14),

              // Source name and URL
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      sourceData.name,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                        color: Color(0xFFF5F0FA),
                      ),
                    ),

                    const SizedBox(height: 4),

                    Text(
                      sourceData.url,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Color(0xFF9C8CAE),
                      ),
                    ),

                    const SizedBox(height: 7),

                    // Built-in or custom label
                    Text(
                      sourceData.type == SourceType.builtIn
                          ? 'Built-in source'
                          : 'Custom source',
                      style: const TextStyle(
                        fontSize: 11,
                        color: Color(0xFFB49ACB),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(width: 8),

              // Extension status
              _ExtensionStatus(
                isInstalled: sourceData.isExtensionInstalled,
              ),

              const SizedBox(width: 8),

              const Icon(
                Icons.chevron_right_rounded,
                size: 21,
                color: Color(0xFF8B7A9E),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ExtensionStatus extends StatelessWidget {
  final bool isInstalled;

  const _ExtensionStatus({
    required this.isInstalled,
  });

  @override
  Widget build(BuildContext context) {
    final Color statusColor = isInstalled
        ? const Color(0xFF34D399)
        : const Color(0xFFFBBF24);

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 9,
        vertical: 5,
      ),
      decoration: BoxDecoration(
        color: statusColor.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: statusColor.withValues(alpha: 0.35),
        ),
      ),
      child: Text(
        isInstalled ? 'Available' : 'Website',
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w600,
          color: statusColor,
        ),
      ),
    );
  }
}
