// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'PrompterPal';

  @override
  String get homeScreenTitle => 'Home';

  @override
  String get scriptsTabTitle => 'Scripts';

  @override
  String get videosTabTitle => 'Videos';

  @override
  String get settingsTabTitle => 'Settings';

  @override
  String get createNewScript => 'Create New Script';

  @override
  String get editScript => 'Edit Script';

  @override
  String get deleteScript => 'Delete Script';

  @override
  String get scriptTitle => 'Script Title';

  @override
  String get scriptContent => 'Script Content';

  @override
  String get previewScript => 'Preview Script';

  @override
  String get recordVideo => 'Record Video';

  @override
  String get saveScript => 'Save Script';

  @override
  String get speed => 'Speed';

  @override
  String get fontSize => 'Font Size';

  @override
  String get toggleMirrorMode => 'Toggle Mirror Mode';

  @override
  String get decreaseSpeed => 'Decrease Speed';

  @override
  String get increaseSpeed => 'Increase Speed';

  @override
  String get decreaseFontSize => 'Decrease Font Size';

  @override
  String get increaseFontSize => 'Increase Font Size';

  @override
  String get resetScrolling => 'Reset Scrolling';

  @override
  String get startScrolling => 'Start Scrolling';

  @override
  String get pauseScrolling => 'Pause Scrolling';

  @override
  String get goToRecordingScreen => 'Go to Recording Screen';

  @override
  String get onboardingImportTitle => 'Import';

  @override
  String get onboardingImportDescription =>
      'Easily import scripts from your device or cloud storage.';

  @override
  String get onboardingEditTitle => 'Edit';

  @override
  String get onboardingEditDescription =>
      'Edit and customize your scripts with an intuitive editor.';

  @override
  String get onboardingTeleprompterTitle => 'Teleprompt';

  @override
  String get onboardingTeleprompterDescription =>
      'Use professional teleprompter features for seamless presentations.';

  @override
  String get done => 'Done';

  @override
  String get next => 'Next';

  @override
  String get skip => 'Skip';

  @override
  String wordsPerMinute(int count) {
    return '$count WPM';
  }

  @override
  String pixelSize(int size) {
    return '${size}px';
  }

  @override
  String get countdownGo => 'GO!';
}
