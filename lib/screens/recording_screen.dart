import 'package:flutter/material.dart';
import 'package:camera/camera.dart';
import 'dart:io';
import '../services/database_service.dart';
import '../models/video.dart';

class RecordingScreen extends StatefulWidget {
  final String scriptContent;
  final String scriptTitle;

  const RecordingScreen({
    super.key,
    required this.scriptContent,
    required this.scriptTitle,
  });

  @override
  State<RecordingScreen> createState() => _RecordingScreenState();
}

class _RecordingScreenState extends State<RecordingScreen> {
  CameraController? _cameraController;
  List<CameraDescription>? _cameras;
  bool _isRecording = false;
  bool _isInitialized = false;

  // Teleprompter settings
  double _fontSize = 24.0;
  double _scrollSpeed = 1.0;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _initializeCamera();
  }

  Future<void> _initializeCamera() async {
    try {
      _cameras = await availableCameras();
      if (_cameras!.isNotEmpty) {
        _cameraController = CameraController(
          _cameras![0], // Use front camera for teleprompter recording
          ResolutionPreset.high,
        );
        await _cameraController!.initialize();
        if (mounted) {
          setState(() {
            _isInitialized = true;
          });
        }
      }
    } catch (e) {
      debugPrint('Error initializing camera: $e');
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Camera not available: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _startRecording() async {
    if (_cameraController == null || !_cameraController!.value.isInitialized) {
      return;
    }

    try {
      await _cameraController!.startVideoRecording();
      if (!mounted) return;
      setState(() {
        _isRecording = true;
      });
      _startScrolling();
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error starting recording: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _stopRecording() async {
    if (_cameraController == null || !_isRecording) {
      return;
    }

    try {
      final videoFile = await _cameraController!.stopVideoRecording();
      setState(() {
        _isRecording = false;
      });
      _stopScrolling();

      // Save video to database
      await _saveVideoToDatabase(videoFile.path);

      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Recording saved successfully!'),
            backgroundColor: Colors.green,
          ),
        );
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error stopping recording: $e'),
            backgroundColor: Colors.red,
          ),
        );
      }
    }
  }

  Future<void> _saveVideoToDatabase(String filePath) async {
    try {
      final file = File(filePath);
      final fileSize = await file.length();
      final video = VideoModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        filename:
            '${widget.scriptTitle}_${DateTime.now().millisecondsSinceEpoch}.mp4',
        filePath: filePath,
        duration: const Duration(
          seconds: 0,
        ), // We'd need to calculate this properly
        recordedAt: DateTime.now(),
        fileSize: fileSize,
      );

      await DatabaseService().insertVideo(video);
    } catch (e) {
      debugPrint('Error saving video to database: $e');
    }
  }

  void _startScrolling() {
    if (_scrollController.hasClients) {
      // Auto-scroll the teleprompter text
      final duration = Duration(
        milliseconds: (widget.scriptContent.length * 100 / _scrollSpeed)
            .round(),
      );

      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: duration,
        curve: Curves.linear,
      );
    }
  }

  void _stopScrolling() {
    _scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeOut,
    );
  }

  @override
  void dispose() {
    _cameraController?.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        foregroundColor: Colors.white,
        title: Text(widget.scriptTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: _showSettings,
          ),
        ],
      ),
      body: Stack(
        children: [
          // Main content
          Column(
            children: [
              // Teleprompter text area
              Expanded(
                child: Container(
                  padding: const EdgeInsets.all(20),
                  child: SingleChildScrollView(
                    controller: _scrollController,
                    child: Text(
                      widget.scriptContent,
                      style: TextStyle(
                        fontSize: _fontSize,
                        color: Colors.white,
                        height: 1.5,
                        fontWeight: FontWeight.w500,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                ),
              ),

              // Recording controls
              Container(
                padding: const EdgeInsets.all(20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    // Font size controls
                    IconButton(
                      onPressed: () {
                        setState(() {
                          _fontSize = (_fontSize - 2).clamp(12.0, 48.0);
                        });
                      },
                      icon: const Icon(
                        Icons.text_decrease,
                        color: Colors.white,
                      ),
                      tooltip: 'Decrease font size',
                    ),

                    // Record button
                    GestureDetector(
                      onTap: _isInitialized
                          ? (_isRecording ? _stopRecording : _startRecording)
                          : null,
                      child: Container(
                        width: 80,
                        height: 80,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: _isRecording ? Colors.red : Colors.white,
                          border: Border.all(
                            color: _isRecording ? Colors.white : Colors.red,
                            width: 4,
                          ),
                        ),
                        child: Icon(
                          _isRecording ? Icons.stop : Icons.fiber_manual_record,
                          size: 40,
                          color: _isRecording ? Colors.white : Colors.red,
                        ),
                      ),
                    ),

                    // Font size controls
                    IconButton(
                      onPressed: () {
                        setState(() {
                          _fontSize = (_fontSize + 2).clamp(12.0, 48.0);
                        });
                      },
                      icon: const Icon(
                        Icons.text_increase,
                        color: Colors.white,
                      ),
                      tooltip: 'Increase font size',
                    ),
                  ],
                ),
              ),
            ],
          ),

          // Camera preview (small, in corner)
          if (_isInitialized && _cameraController != null)
            Positioned(
              top: 20,
              right: 20,
              child: Container(
                width: 120,
                height: 160,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.white, width: 2),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(6),
                  child: CameraPreview(_cameraController!),
                ),
              ),
            ),
        ],
      ),
    );
  }

  void _showSettings() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Recording Settings'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: const Text('Scroll Speed'),
              subtitle: Slider(
                value: _scrollSpeed,
                min: 0.5,
                max: 3.0,
                divisions: 10,
                label: _scrollSpeed.toStringAsFixed(1),
                onChanged: (value) {
                  setState(() {
                    _scrollSpeed = value;
                  });
                },
              ),
            ),
            ListTile(
              title: const Text('Font Size'),
              subtitle: Slider(
                value: _fontSize,
                min: 12.0,
                max: 48.0,
                divisions: 18,
                label: _fontSize.toStringAsFixed(0),
                onChanged: (value) {
                  setState(() {
                    _fontSize = value;
                  });
                },
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}
