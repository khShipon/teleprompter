import 'package:flutter/material.dart';
import '../models/script.dart';
import '../services/database_service.dart';
import '../screens/script_editor_screen.dart';

class PromptTile extends StatelessWidget {
  final Script prompt;
  
  const PromptTile({
    super.key,
    required this.prompt,
  });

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
          onSelected: (value) {
            switch (value) {
              case 'edit':
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ScriptEditorScreen(script: prompt),
                  ),
                );
                break;
              case 'delete':
                DatabaseService().deleteScript(prompt.id);
                // Ideally we'd trigger a rebuild here, but for now this handles the deletion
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
