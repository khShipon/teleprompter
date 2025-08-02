import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../models/script.dart';
import '../services/database_service.dart';
import '../widgets/prompt_tile.dart';
import 'script_editor_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('PrompterPal'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.cast),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.more_vert),
            onPressed: () {},
          ),
        ],
      ),
      body: FutureBuilder<List<Script>>(
        future: DatabaseService().getAllScripts(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return const Center(child: Text('Error loading scripts'));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text('No scripts found'));
          }
          final scripts = snapshot.data!;
          return ListView.builder(
            itemCount: scripts.length,
            itemBuilder: (context, index) {
              final script = scripts[index];
              return PromptTile(prompt: script)
                  .animate()
                  .fade(duration: 600.ms, delay: Duration(milliseconds: index * 100))
                  .slideY(
                    begin: 0.2, 
                    duration: 600.ms, 
                    delay: Duration(milliseconds: index * 100),
                  );
            },
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => const ScriptEditorScreen(),
            ),
          );
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
