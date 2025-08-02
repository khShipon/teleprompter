import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[Locale('en')];

  /// The title of the application
  ///
  /// In en, this message translates to:
  /// **'PrompterPal'**
  String get appTitle;

  /// Title for the home screen
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get homeScreenTitle;

  /// Title for the scripts tab
  ///
  /// In en, this message translates to:
  /// **'Scripts'**
  String get scriptsTabTitle;

  /// Title for the videos tab
  ///
  /// In en, this message translates to:
  /// **'Videos'**
  String get videosTabTitle;

  /// Title for the settings tab
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTabTitle;

  /// Button text for creating a new script
  ///
  /// In en, this message translates to:
  /// **'Create New Script'**
  String get createNewScript;

  /// Button text for editing a script
  ///
  /// In en, this message translates to:
  /// **'Edit Script'**
  String get editScript;

  /// Button text for deleting a script
  ///
  /// In en, this message translates to:
  /// **'Delete Script'**
  String get deleteScript;

  /// Label for script title field
  ///
  /// In en, this message translates to:
  /// **'Script Title'**
  String get scriptTitle;

  /// Label for script content field
  ///
  /// In en, this message translates to:
  /// **'Script Content'**
  String get scriptContent;

  /// Button text for previewing a script
  ///
  /// In en, this message translates to:
  /// **'Preview Script'**
  String get previewScript;

  /// Button text for recording a video
  ///
  /// In en, this message translates to:
  /// **'Record Video'**
  String get recordVideo;

  /// Button text for saving a script
  ///
  /// In en, this message translates to:
  /// **'Save Script'**
  String get saveScript;

  /// Label for speed control
  ///
  /// In en, this message translates to:
  /// **'Speed'**
  String get speed;

  /// Label for font size control
  ///
  /// In en, this message translates to:
  /// **'Font Size'**
  String get fontSize;

  /// Tooltip for mirror mode toggle button
  ///
  /// In en, this message translates to:
  /// **'Toggle Mirror Mode'**
  String get toggleMirrorMode;

  /// Tooltip for decrease speed button
  ///
  /// In en, this message translates to:
  /// **'Decrease Speed'**
  String get decreaseSpeed;

  /// Tooltip for increase speed button
  ///
  /// In en, this message translates to:
  /// **'Increase Speed'**
  String get increaseSpeed;

  /// Tooltip for decrease font size button
  ///
  /// In en, this message translates to:
  /// **'Decrease Font Size'**
  String get decreaseFontSize;

  /// Tooltip for increase font size button
  ///
  /// In en, this message translates to:
  /// **'Increase Font Size'**
  String get increaseFontSize;

  /// Tooltip for reset scrolling button
  ///
  /// In en, this message translates to:
  /// **'Reset Scrolling'**
  String get resetScrolling;

  /// Tooltip for start scrolling button
  ///
  /// In en, this message translates to:
  /// **'Start Scrolling'**
  String get startScrolling;

  /// Tooltip for pause scrolling button
  ///
  /// In en, this message translates to:
  /// **'Pause Scrolling'**
  String get pauseScrolling;

  /// Tooltip for recording screen button
  ///
  /// In en, this message translates to:
  /// **'Go to Recording Screen'**
  String get goToRecordingScreen;

  /// Title for import step in onboarding
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get onboardingImportTitle;

  /// Description for import step in onboarding
  ///
  /// In en, this message translates to:
  /// **'Easily import scripts from your device or cloud storage.'**
  String get onboardingImportDescription;

  /// Title for edit step in onboarding
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get onboardingEditTitle;

  /// Description for edit step in onboarding
  ///
  /// In en, this message translates to:
  /// **'Edit and customize your scripts with an intuitive editor.'**
  String get onboardingEditDescription;

  /// Title for teleprompter step in onboarding
  ///
  /// In en, this message translates to:
  /// **'Teleprompt'**
  String get onboardingTeleprompterTitle;

  /// Description for teleprompter step in onboarding
  ///
  /// In en, this message translates to:
  /// **'Use professional teleprompter features for seamless presentations.'**
  String get onboardingTeleprompterDescription;

  /// Done button text
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// Next button text
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// Skip button text
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get skip;

  /// Words per minute display
  ///
  /// In en, this message translates to:
  /// **'{count} WPM'**
  String wordsPerMinute(int count);

  /// Pixel size display
  ///
  /// In en, this message translates to:
  /// **'{size}px'**
  String pixelSize(int size);

  /// Text displayed when countdown reaches zero
  ///
  /// In en, this message translates to:
  /// **'GO!'**
  String get countdownGo;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
