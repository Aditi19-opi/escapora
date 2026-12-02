import 'package:flutter/material.dart';

import '../../../../shared/theme/app_theme.dart';
import '../../data/models/source_model.dart';
import 'source_list_item.dart';

class AllSourcesSection extends StatelessWidget {
  final List<SourceModel> sources;
  final ValueChanged<SourceModel>? onSourceTap;

  const AllSourcesSection({
    super.key,
    required this.sources,
    this.onSourceTap,
  });

  @override
  Widget build(BuildContext context) {
    final String countLabel =
        '${sources.length} ${sources.length == 1 ? 'source' : 'sources'}';

    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppLayout.horizontalPadding,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'All Sources',
                style: TextStyle(
                  fontSize: 18.5,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                  letterSpacing: 0.1,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 4.5,
                ),
                decoration: BoxDecoration(
                  color: AppColors.surfaceInput,
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: AppColors.borderSubtle),
                ),
                child: Text(
                  countLabel,
                  style: const TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w500,
                    color: AppColors.textSecondary,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          if (sources.isEmpty)
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 34, horizontal: 20),
              decoration: AppDecorations.card(radius: 18),
              child: const Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    Icons.layers_clear_outlined,
                    size: 28,
                    color: AppColors.textMuted,
                  ),
                  SizedBox(height: 10),
                  Text(
                    'No matching sources found.',
                    style: TextStyle(
                      fontSize: 13.5,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            )
          else
            LayoutBuilder(
              builder: (context, constraints) {
                if (constraints.maxWidth >= 640) {
                  return _buildTwoColumnGrid();
                }

                return Column(
                  children: sources.asMap().entries.map((entry) {
                    final int index = entry.key;
                    final SourceModel source = entry.value;
                    final bool isLast = index == sources.length - 1;

                    return Padding(
                      padding: EdgeInsets.only(bottom: isLast ? 0 : 12),
                      child: SourceListItem(
                        sourceData: source,
                        onTap: () {
                          onSourceTap?.call(source);
                        },
                      ),
                    );
                  }).toList(),
                );
              },
            ),
        ],
      ),
    );
  }

  Widget _buildTwoColumnGrid() {
    final rows = <Widget>[];
    for (int i = 0; i < sources.length; i += 2) {
      final hasSecond = i + 1 < sources.length;
      rows.add(
        Padding(
          padding: EdgeInsets.only(bottom: i + 2 < sources.length ? 12 : 0),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: SourceListItem(
                  sourceData: sources[i],
                  onTap: () {
                    onSourceTap?.call(sources[i]);
                  },
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: hasSecond
                    ? SourceListItem(
                        sourceData: sources[i + 1],
                        onTap: () {
                          onSourceTap?.call(sources[i + 1]);
                        },
                      )
                    : const SizedBox.shrink(),
              ),
            ],
          ),
        ),
      );
    }
    return Column(children: rows);
  }
}
