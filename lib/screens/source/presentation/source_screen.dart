import 'package:flutter/material.dart';
import 'package:novel_reader/screens/source/data/models/source_model.dart';
import 'package:novel_reader/screens/source/presentation/widgets/all_source_section.dart';
import 'package:novel_reader/screens/source/presentation/widgets/source_actions.dart';
import 'package:novel_reader/shared/theme/app_theme.dart';
import 'package:novel_reader/shared/widgets/screen_header.dart';
import '../data/sample_source.dart';

class SourceScreen extends StatelessWidget {
  const SourceScreen({super.key});

  void _handleAppTap(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Add book options will be implemented next.'),
      ),
    );
  }

  void _handleSourceTap(
    BuildContext context,
    SourceModel source,
  ) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Selected: ${source.name}'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: AppAmbientBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.only(bottom: 28),
            child: ResponsiveContentContainer(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const ScreenHeader(
                    title: 'Source',
                    subtitle: 'Explore and read from your favourite sources.',
                  ),
                  const SizedBox(height: 14),
                  SourceActions(onAddTap: () => _handleAppTap(context)),
                  const SizedBox(height: AppLayout.sectionSpacing),
                  AllSourcesSection(
                    sources: sampleSources,
                    onSourceTap: (source) {
                      _handleSourceTap(context, source);
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
