import 'package:flutter/material.dart';
import '../models/script.dart';
import '../services/database_service.dart';
import '../theme/colors.dart';
import '../theme/typography.dart';
import '../theme/elevation.dart';
import 'teleprompter_player_screen.dart';

class ScriptEditorScreen extends StatefulWidget {
  final Script? script;
  
  const ScriptEditorScreen({super.key, this.script});

  @override
  State<ScriptEditorScreen> createState() => _ScriptEditorScreenState();
}

class _ScriptEditorScreenState extends State<ScriptEditorScreen> {
  late TextEditingController _titleController;
  late TextEditingController _contentController;
  bool _isModified = false;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.script?.title ?? 'Untitled Script');
    _contentController = TextEditingController(text: widget.script?.content ?? '');
    
    // Listen for changes to mark as modified
    _titleController.addListener(_onTextChanged);
    _contentController.addListener(_onTextChanged);
  }

  void _onTextChanged() {
    if (!_isModified) {
      setState(() {
        _isModified = true;
      });
    }
  }

  @override
  void dispose() {
    _titleController.dispose();
    _contentController.dispose();
    super.dispose();
  }

  void _saveScript() {
    if (_titleController.text.trim().isEmpty || _contentController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter both title and content')),
      );
      return;
    }

    // Create or update script
    final script = Script(
      id: widget.script?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
      title: _titleController.text.trim(),
      content: _contentController.text.trim(),
      createdAt: widget.script?.createdAt ?? DateTime.now(),
      updatedAt: DateTime.now(),
    );

    DatabaseService().insertScript(script);
    Navigator.pop(context, script);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.script == null ? 'New Script' : 'Edit Script'),
        actions: [
          TextButton(
            onPressed: _saveScript,
            child: const Text('Save'),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _titleController,
              decoration: const InputDecoration(
                labelText: 'Script Title',
                border: OutlineInputBorder(),
              ),
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            Expanded(
              child: TextField(
                controller: _contentController,
                decoration: const InputDecoration(
                  labelText: 'Script Content',
                  border: OutlineInputBorder(),
                  alignLabelWithHint: true,
                ),
                maxLines: null,
                expands: true,
                textAlignVertical: TextAlignVertical.top,
                style: const TextStyle(fontSize: 16, height: 1.5),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      // Navigate to teleprompter player
                      if (_contentController.text.trim().isNotEmpty) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => TeleprompterPlayerScreen(
                              scriptContent: _contentController.text.trim(),
                              scriptTitle: _titleController.text.trim(),
                            ),
                          ),
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Please enter script content to preview')),
                        );
                      }
                    },
                    icon: const Icon(Icons.play_arrow),
                    label: const Text('Preview'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      // Navigate to recording screen
                      if (_contentController.text.trim().isNotEmpty) {
                        // TODO: Navigate to recording screen with current content
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Please enter script content to record')),
                        );
                      }
                    },
                    icon: const Icon(Icons.videocam),
                    label: const Text('Record'),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
