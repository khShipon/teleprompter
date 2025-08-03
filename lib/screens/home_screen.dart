import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../models/script.dart';
import '../services/database_service.dart';
import '../widgets/prompt_tile.dart';
import 'script_editor_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late Future<List<Script>> _scriptsFuture;

  @override
  void initState() {
    super.initState();
    _refreshScripts();
  }

  void _refreshScripts() {
    setState(() {
      _scriptsFuture = DatabaseService().getAllScripts();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('PrompterPal'),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            tooltip: 'Search scripts',
            onPressed: () {
              // Search functionality not implemented yet
            },
          ),
          IconButton(
            icon: const Icon(Icons.refresh),
            tooltip: 'Refresh scripts',
            onPressed: _refreshScripts,
          ),
          IconButton(
            icon: const Icon(Icons.more_vert),
            tooltip: 'More options',
            onPressed: () {
              // More options functionality not implemented yet
            },
          ),
        ],
      ),
      body: RefreshIndicator(
        onRefresh: () async {
          _refreshScripts();
        },
        child: FutureBuilder<List<Script>>(
          future: _scriptsFuture,
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.error_outline,
                      size: 64,
                      color: Colors.red,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Error loading scripts',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Error: ${snapshot.error}',
                      style: Theme.of(context).textTheme.bodyMedium,
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 16),
                    ElevatedButton(
                      onPressed: _refreshScripts,
                      child: const Text('Try Again'),
                    ),
                  ],
                ),
              );
            } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
              return Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.description_outlined,
                      size: 64,
                      color: Colors.grey,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'No scripts found',
                      style: Theme.of(context).textTheme.headlineSmall,
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Create your first script by tapping the + button',
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              );
            }
            final scripts = snapshot.data!;
            return ListView.builder(
              itemCount: scripts.length,
              itemBuilder: (context, index) {
                final script = scripts[index];
                return PromptTile(
                      prompt: script,
                      onDeleted:
                          _refreshScripts, // Refresh when a script is deleted
                    )
                    .animate()
                    .fade(
                      duration: 600.ms,
                      delay: Duration(milliseconds: index * 100),
                    )
                    .slideY(
                      begin: 0.2,
                      duration: 600.ms,
                      delay: Duration(milliseconds: index * 100),
                    );
              },
            );
          },
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () async {
          final result = await Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const ScriptEditorScreen()),
          );
          if (result != null) {
            _refreshScripts(); // Refresh the list when returning from editor
          }
        },
        tooltip: 'Create new script',
        child: const Icon(Icons.add),
      ),
    );
  }
}
