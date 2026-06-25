import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/subject_provider.dart';
import '../providers/theme_provider.dart';

class SummaryScreen extends StatelessWidget {
  const SummaryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final subjectProvider = context.watch<SubjectProvider>();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Summary'),
        actions: [
          Consumer<ThemeProvider>(
            builder: (context, themeProvider, _) {
              return IconButton(
                icon: Icon(
                  themeProvider.isDarkMode ? Icons.light_mode : Icons.dark_mode,
                ),
                onPressed: () => themeProvider.toggleTheme(),
              );
            },
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildSummaryCard(
              theme,
              'Total Subjects',
              '${subjectProvider.totalSubjects}',
            ),
            const SizedBox(height: 16),
            _buildSummaryCard(
              theme,
              'Average Mark',
              subjectProvider.averageMark.toStringAsFixed(2),
            ),
            const SizedBox(height: 16),
            _buildSummaryCard(
              theme,
              'Overall Grade',
              subjectProvider.overallGrade,
            ),
            const SizedBox(height: 16),
            _buildSummaryCard(
              theme,
              'Passing Subjects',
              '${subjectProvider.passingSubjects.length}',
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryCard(ThemeData theme, String label, String value) {
    return Card(
      color: theme.cardColor,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              label,
              style: TextStyle(
                fontSize: 16,
                color: theme.colorScheme.onSurface,
              ),
            ),
            Text(
              value,
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: theme.colorScheme.primary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}