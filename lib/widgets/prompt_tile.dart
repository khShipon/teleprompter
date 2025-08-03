import 'package:flutter/material.dart';
import '../models/script.dart';
import '../services/database_service.dart';
import '../screens/script_editor_screen.dart';

class PromptTile extends StatelessWidget {
  final Script prompt;
  final VoidCallback? onDeleted;
  
  const PromptTile({
    super.key,
    required this.prompt,
    this.onDeleted,
  });

  void _showDeleteConfirmation(BuildContext context) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Delete Script'),
          content: Text('Are you sure you want to delete "${prompt.title}"?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () async {
                Navigator.of(context).pop();
                try {
                  await DatabaseService().deleteScript(prompt.id);
                  if (onDeleted != null) {
                    onDeleted!();
                  }
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Script deleted successfully'),
                        backgroundColor: Colors.green,
                      ),
                    );
                  }
                } catch (e) {
                  if (context.mounted) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('Error deleting script: $e'),
                        backgroundColor: Colors.red,
                      ),
                    );
                  }
                }
              },
              style: TextButton.styleFrom(foregroundColor: Colors.red),
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: ListTile(
        leading: const Icon(Icons.description),
        title: Text(prompt.title),
        subtitle: Text(prompt.preview),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => ScriptEditorScreen(script: prompt),
            ),
          );
        },
        trailing: PopupMenuButton(
          onSelected: (value) async {
            switch (value) {
              case 'edit':
                final result = await Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ScriptEditorScreen(script: prompt),
                  ),
                );
                if (result != null && onDeleted != null) {
                  onDeleted!(); // Refresh parent when script is edited
                }
                break;
              case 'delete':
                _showDeleteConfirmation(context);
                break;
            }
          },
          itemBuilder: (context) => [
            const PopupMenuItem(
              value: 'edit',
              child: Text('Edit'),
            ),
            const PopupMenuItem(
              value: 'delete',
              child: Text('Delete'),
            ),
          ],
        ),
      ),
    );
  }
}
