import 'package:flutter/material.dart';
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
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'All Sources',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFFF5F0FA),
                ),
              ),
              Text(
                countLabel,
                style: const TextStyle(
                  fontSize: 13,
                  color: Color(0xFF9C8CAE),
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          if (sources.isEmpty)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 28),
              child: Center(
                child: Text(
                  'No matching sources found.',
                  style: TextStyle(
                    fontSize: 14,
                    color: Color(0xFF9C8CAE),
                  ),
                ),
              ),
            )
          else
            ...sources.asMap().entries.map((entry) {
              final int index = entry.key;
              final SourceModel source = entry.value;
              final bool isLast = index == sources.length - 1;

              return Padding(
                padding: EdgeInsets.only(bottom: isLast ? 24 : 12),
                child: SourceListItem(
                  sourceData: source,
                  onTap: () {
                    onSourceTap?.call(source);
                  },
                ),
              );
            }),
        ],
      ),
    );
  }
}
