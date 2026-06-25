import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/subject_provider.dart';
import '../providers/theme_provider.dart';

class SubjectListScreen extends StatelessWidget {
  const SubjectListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final subjectProvider = context.watch<SubjectProvider>();
    final subjects = subjectProvider.subjects;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Subject List'),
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
      body: subjects.isEmpty
          ? Center(
              child: Text(
                'No subjects added yet',
                style: TextStyle(color: theme.colorScheme.onSurface),
              ),
            )
          : ListView.builder(
              itemCount: subjects.length,
              itemBuilder: (context, index) {
                final subject = subjects[index];
                return Dismissible(
                  key: ValueKey(subject.hashCode.toString() + index.toString()),
                  direction: DismissDirection.endToStart,
                  background: Container(
                    color: theme.colorScheme.error,
                    alignment: Alignment.centerRight,
                    padding: const EdgeInsets.only(right: 20),
                    child: Icon(Icons.delete, color: theme.colorScheme.onPrimary),
                  ),
                  onDismissed: (direction) {
                    final removedName = subject.name;
                    context.read<SubjectProvider>().removeSubject(index);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('$removedName removed')),
                    );
                  },
                  child: Card(
                    color: theme.cardColor,
                    margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    child: ListTile(
                      title: Text(
                        subject.name,
                        style: TextStyle(color: theme.colorScheme.onSurface),
                      ),
                      subtitle: Text(
                        'Mark: ${subject.mark.toStringAsFixed(1)}',
                        style: TextStyle(color: theme.colorScheme.onSurface),
                      ),
                      trailing: CircleAvatar(
                        backgroundColor: theme.colorScheme.secondary,
                        child: Text(
                          subject.grade,
                          style: TextStyle(color: theme.colorScheme.onPrimary),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
    );
  }
}