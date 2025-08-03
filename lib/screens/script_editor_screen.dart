import 'package:flutter/material.dart';
import '../models/script.dart';
import '../services/database_service.dart';
import '../services/onboarding_service.dart';
import '../widgets/gradient_button.dart';
import 'teleprompter_player_screen.dart';
import 'recording_screen.dart';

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
  
  // Global keys for tutorial coach marks
  final GlobalKey _titleFieldKey = GlobalKey();
  final GlobalKey _contentFieldKey = GlobalKey();
  final GlobalKey _previewButtonKey = GlobalKey();
  final GlobalKey _recordButtonKey = GlobalKey();
  final GlobalKey _saveButtonKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.script?.title ?? 'Untitled Script');
    _contentController = TextEditingController(text: widget.script?.content ?? '');
    
    // Listen for changes to mark as modified
    _titleController.addListener(_onTextChanged);
    _contentController.addListener(_onTextChanged);
    
    // Show tutorial on first visit
    _checkAndShowTutorial();
  }
  
  void _checkAndShowTutorial() async {
    final isTutorialShown = await OnboardingService.isTutorialShown();
    if (!isTutorialShown && widget.script == null && mounted) {
      // Only show tutorial for new scripts and if not shown before
      WidgetsBinding.instance.addPostFrameCallback((_) {
        Future.delayed(const Duration(milliseconds: 500), () {
          if (mounted) {
            final targets = OnboardingService.createScriptEditorTargets(
              titleFieldKey: _titleFieldKey,
              contentFieldKey: _contentFieldKey,
              previewButtonKey: _previewButtonKey,
              recordButtonKey: _recordButtonKey,
              saveButtonKey: _saveButtonKey,
            );
            OnboardingService.showTutorial(context, targets);
          }
        });
      });
    }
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

  Future<void> _saveScript() async {
    if (_titleController.text.trim().isEmpty || _contentController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter both title and content')),
      );
      return;
    }

    try {
      // Create or update script
      final script = Script(
        id: widget.script?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
        title: _titleController.text.trim(),
        content: _contentController.text.trim(),
        createdAt: widget.script?.createdAt ?? DateTime.now(),
        updatedAt: DateTime.now(),
      );

      if (widget.script == null) {
        await DatabaseService().insertScript(script);
      } else {
        await DatabaseService().updateScript(script);
      }
      
      setState(() {
        _isModified = false;
      });
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Script saved successfully!'),
            backgroundColor: Colors.green,
          ),
        );
        Navigator.pop(context, script);
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error saving script: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.script == null ? 'New Script' : 'Edit Script'),
        actions: [
          TextButton(
            key: _saveButtonKey,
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
              key: _titleFieldKey,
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
                key: _contentFieldKey,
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
                  child: GradientButton(
                    key: _previewButtonKey,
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
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.play_arrow, color: Colors.white),
                        SizedBox(width: 8),
                        Text('Preview', style: TextStyle(color: Colors.white)),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: GradientButton(
                    key: _recordButtonKey,
                    onPressed: () {
                      // Navigate to recording screen
                      if (_contentController.text.trim().isNotEmpty) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => RecordingScreen(
                              scriptContent: _contentController.text.trim(),
                              scriptTitle: _titleController.text.trim().isNotEmpty
                                  ? _titleController.text.trim()
                                  : 'Untitled Script',
                            ),
                          ),
                        );
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(content: Text('Please enter script content to record')),
                        );
                      }
                    },
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(Icons.videocam, color: Colors.white),
                        SizedBox(width: 8),
                        Text('Record', style: TextStyle(color: Colors.white)),
                      ],
                    ),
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
