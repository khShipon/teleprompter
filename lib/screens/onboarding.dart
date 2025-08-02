import 'package:flutter/material.dart';
import 'package:introduction_screen/introduction_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return IntroductionScreen(
      pages: [
        PageViewModel(
          title: "Import",
          body: "Easily import scripts from your device or cloud storage.",
          image: Center(child: Icon(Icons.import_contacts, size: 100, color: Colors.blue)),
        ),
        PageViewModel(
          title: "Edit",
          body: "Edit and customize your scripts with an intuitive editor.",
          image: Center(child: Icon(Icons.edit, size: 100, color: Colors.green)),
        ),
        PageViewModel(
          title: "Teleprompt",
          body: "Use professional teleprompter features for seamless presentations.",
          image: Center(child: Icon(Icons.screen_share, size: 100, color: Colors.orange)),
        ),
      ],
      onDone: () async {
        // When done go to home and set flag
        final prefs = await SharedPreferences.getInstance();
        await prefs.setBool('onboardingComplete', true);
        if (context.mounted) {
          Navigator.of(context).pushReplacementNamed('/main');
        }
      },
      onSkip: () async {
        // You can also override onSkip callback
        final prefs = await SharedPreferences.getInstance();
        await prefs.setBool('onboardingComplete', true);
        if (context.mounted) {
          Navigator.of(context).pushReplacementNamed('/main');
        }
      },
      showSkipButton: true,
      skip: const Icon(Icons.skip_next),
      next: const Icon(Icons.arrow_forward),
      done: const Text("Done", style: TextStyle(fontWeight: FontWeight.w600)),
    );
  }
}
