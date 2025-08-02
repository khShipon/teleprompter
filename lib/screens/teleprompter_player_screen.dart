import 'package:flutter/material.dart';
import 'dart:async';

class TeleprompterPlayerScreen extends StatefulWidget {
  final String scriptContent;
  final String scriptTitle;

  const TeleprompterPlayerScreen({
    super.key,
    required this.scriptContent,
    required this.scriptTitle,
  });

  @override
  State<TeleprompterPlayerScreen> createState() => _TeleprompterPlayerScreenState();
}

class _TeleprompterPlayerScreenState extends State<TeleprompterPlayerScreen> {
  late ScrollController _scrollController;
  Timer? _scrollTimer;
  Timer? _countdownTimer;
  
  bool _isPlaying = false;
  bool _isMirrored = false;
  bool _showCountdown = false;
  int _countdownSeconds = 3;
  
  double _scrollSpeed = 120.0; // words per minute
  double _fontSize = 24.0;
  
  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController();
  }

  @override
  void dispose() {
    _scrollTimer?.cancel();
    _countdownTimer?.cancel();
    _scrollController.dispose();
    super.dispose();
  }

  void _startCountdown() {
    setState(() {
      _showCountdown = true;
      _countdownSeconds = 3;
    });

    _countdownTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        _countdownSeconds--;
      });

      if (_countdownSeconds <= 0) {
        timer.cancel();
        setState(() {
          _showCountdown = false;
        });
        _startScrolling();
      }
    });
  }

  void _startScrolling() {
    if (_isPlaying) return;

    setState(() {
      _isPlaying = true;
    });

    // Calculate scroll speed based on words per minute
    const double pixelsPerSecond = 50.0; // Adjust based on _scrollSpeed
    const int intervalMs = 50;
    final double scrollIncrement = (pixelsPerSecond * intervalMs) / 1000;

    _scrollTimer = Timer.periodic(Duration(milliseconds: intervalMs), (timer) {
      if (_scrollController.hasClients) {
        final maxScrollExtent = _scrollController.position.maxScrollExtent;
        final currentPosition = _scrollController.position.pixels;

        if (currentPosition >= maxScrollExtent) {
          _pauseScrolling();
          return;
        }

        _scrollController.animateTo(
          currentPosition + scrollIncrement,
          duration: Duration(milliseconds: intervalMs),
          curve: Curves.linear,
        );
      }
    });
  }

  void _pauseScrolling() {
    _scrollTimer?.cancel();
    setState(() {
      _isPlaying = false;
    });
  }

  void _resetScrolling() {
    _scrollTimer?.cancel();
    _scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeOut,
    );
    setState(() {
      _isPlaying = false;
    });
  }

  void _adjustSpeed(double delta) {
    setState(() {
      _scrollSpeed = (_scrollSpeed + delta).clamp(60.0, 300.0);
    });
  }

  void _adjustFontSize(double delta) {
    setState(() {
      _fontSize = (_fontSize + delta).clamp(12.0, 48.0);
    });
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
            icon: Icon(_isMirrored ? Icons.flip : Icons.flip_outlined),
            onPressed: () {
              setState(() {
                _isMirrored = !_isMirrored;
              });
            },
            tooltip: 'Toggle Mirror Mode',
          ),
        ],
      ),
      body: Stack(
        children: [
          // Main teleprompter text
          Transform(
            alignment: Alignment.center,
            transform: _isMirrored ? Matrix4.rotationY(3.14159) : Matrix4.identity(),
            child: SingleChildScrollView(
              controller: _scrollController,
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(32.0),
                child: Column(
                  children: [
                    const SizedBox(height: 100), // Top padding
                    Text(
                      widget.scriptContent,
                      style: TextStyle(
                        fontSize: _fontSize,
                        color: Colors.white,
                        height: 1.8,
                        fontWeight: FontWeight.w400,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 500), // Bottom padding
                  ],
                ),
              ),
            ),
          ),

          // Countdown overlay
          if (_showCountdown)
            Container(
              color: Colors.black.withValues(alpha: 0.8),
              child: Center(
                child: Text(
                  _countdownSeconds > 0 ? _countdownSeconds.toString() : 'GO!',
                  style: const TextStyle(
                    fontSize: 120,
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

          // Control panel
          Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              color: Colors.black.withValues(alpha: 0.8),
              padding: const EdgeInsets.all(16.0),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // Speed and font size controls
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      // Speed controls
                      Column(
                        children: [
                          const Text('Speed', style: TextStyle(color: Colors.white, fontSize: 12)),
                          Row(
                            children: [
                              IconButton(
                                icon: const Icon(Icons.remove, color: Colors.white),
                                onPressed: () => _adjustSpeed(-20),
                                tooltip: 'Decrease Speed',
                              ),
                              Text(
                                '${_scrollSpeed.round()} WPM',
                                style: const TextStyle(color: Colors.white, fontSize: 14),
                              ),
                              IconButton(
                                icon: const Icon(Icons.add, color: Colors.white),
                                onPressed: () => _adjustSpeed(20),
                                tooltip: 'Increase Speed',
                              ),
                            ],
                          ),
                        ],
                      ),
                      // Font size controls
                      Column(
                        children: [
                          const Text('Font Size', style: TextStyle(color: Colors.white, fontSize: 12)),
                          Row(
                            children: [
                              IconButton(
                                icon: const Icon(Icons.text_decrease, color: Colors.white),
                                onPressed: () => _adjustFontSize(-2),
                                tooltip: 'Decrease Font Size',
                              ),
                              Text(
                                '${_fontSize.round()}px',
                                style: const TextStyle(color: Colors.white, fontSize: 14),
                              ),
                              IconButton(
                                icon: const Icon(Icons.text_increase, color: Colors.white),
                                onPressed: () => _adjustFontSize(2),
                                tooltip: 'Increase Font Size',
                              ),
                            ],
                          ),
                        ],
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  // Playback controls
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      IconButton(
                        icon: const Icon(Icons.replay, color: Colors.white, size: 32),
                        onPressed: _resetScrolling,
                        tooltip: 'Reset Scrolling',
                      ),
                      IconButton(
                        icon: Icon(
                          _isPlaying ? Icons.pause_circle_filled : Icons.play_circle_filled,
                          color: Colors.white,
                          size: 48,
                        ),
                        onPressed: () {
                          if (_isPlaying) {
                            _pauseScrolling();
                          } else {
                            if (_scrollController.position.pixels == 0) {
                              _startCountdown();
                            } else {
                              _startScrolling();
                            }
                          }
                        },
                        tooltip: _isPlaying ? 'Pause Scrolling' : 'Start Scrolling',
                      ),
                      IconButton(
                        icon: const Icon(Icons.videocam, color: Colors.white, size: 32),
                        onPressed: () {
                          // Navigate to recording screen
                          Navigator.pushNamed(context, '/recording');
                        },
                        tooltip: 'Go to Recording Screen',
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
