import 'package:flutter/material.dart';
import '../core/theme.dart';
import '../services/settings_service.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notificationsEnabled = false;
  String _selectedTheme = 'system';
  String _selectedLanguage = 'en';

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final notifications = await SettingsService.getNotificationsEnabled();
    final theme = await SettingsService.getThemeMode();
    final language = await SettingsService.getLanguage();
    
    setState(() {
      _notificationsEnabled = notifications;
      _selectedTheme = theme;
      _selectedLanguage = language;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings'),
        elevation: 0,
      ),
      body: ListView(
        children: [
          _buildProBanner(),
          _buildAccountSection(),
          _buildAppearanceSection(context),
          _buildScriptCustomizationSection(),
          _buildRemoteControlSection(),
          _buildSubscriptionsSection(),
          _buildOthersSection(),
        ],
      ),
    );
  }

  Widget _buildProBanner() {
    return Card(
      margin: const EdgeInsets.all(16),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Try Pro for free!',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            const Text('Limitless writing, cloud sync, file import, Bluetooth integration'),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () {},
                  child: const Text('Later'),
                ),
                ElevatedButton(
                  onPressed: () {},
                  child: const Text('Learn More'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAccountSection() {
    return _buildSection(
      sectionTitle: 'ACCOUNT',
      children: [
        ListTile(
          title: const Text('Sign in to your account'),
          subtitle: const Text('Log in or create an account'),
          trailing: ElevatedButton(
            onPressed: () {},
            child: const Text('Sign In'),
          ),
        ),
      ],
    );
  }

  Widget _buildAppearanceSection(BuildContext context) {
    return _buildSection(
      sectionTitle: 'APPEARANCE',
      children: [
        ListTile(
          title: const Text('App Theme'),
          subtitle: Text(_getThemeDisplayName(_selectedTheme)),
          onTap: _showThemeDialog,
        ),
        ListTile(
          title: const Text('App Style'),
          subtitle: Row(
            children: [
              Container(width: 20, height: 20, color: Colors.blue),
              const SizedBox(width: 4),
              Container(width: 20, height: 20, color: Colors.green),
              const SizedBox(width: 4),
              Container(width: 20, height: 20, color: Colors.red),
            ],
          ),
        ),
        ListTile(
          title: const Text('Language'),
          subtitle: Text(_selectedLanguage == 'en' ? 'English' : _selectedLanguage),
        ),
      ],
    );
  }

  Widget _buildScriptCustomizationSection() {
    return _buildSection(
      sectionTitle: 'SCRIPT CUSTOMIZATION',
      children: [
        ListTile(
          title: const Text('Customize Script'),
          subtitle: const Text('Font, Text Color, Font Size, Line Spacing'),
        ),
      ],
    );
  }

  Widget _buildRemoteControlSection() {
    return _buildSection(
      sectionTitle: 'REMOTE CONTROL',
      children: [
        ListTile(
          title: const Text('Keyboard Control'),
          subtitle: const Text('Use a physical keyboard to control the teleprompter'),
        ),
        ListTile(
          title: const Text('Presentation Remote'),
          subtitle: const Text('Control with a Bluetooth remote (clicker)'),
        ),
        ListTile(
          title: const Text('Bluetooth Remote Control'),
          subtitle: const Text('Host and remote control the teleprompter with another device'),
        ),
      ],
    );
  }

  Widget _buildSubscriptionsSection() {
    return _buildSection(
      sectionTitle: 'SUBSCRIPTIONS',
      children: [
        ListTile(
          title: const Text('Upgrade to Pro'),
          subtitle: const Text('Access more features like cloud sync and Bluetooth integration'),
          trailing: ElevatedButton(onPressed: () {}, child: const Text('Upgrade')),
        ),
        ListTile(
          title: const Text('Restore Purchase'),
          subtitle: const Text('Restore your previous purchases on a new device'),
        ),
      ],
    );
  }

  Widget _buildOthersSection() {
    return _buildSection(
      sectionTitle: 'OTHERS',
      children: [
        SwitchListTile(
          title: const Text('Enable Notifications'),
          subtitle: const Text('Receive push notifications'),
          value: _notificationsEnabled,
          onChanged: (bool value) async {
            await SettingsService.setNotificationsEnabled(value);
            setState(() {
              _notificationsEnabled = value;
            });
          },
        ),
        ListTile(
          title: const Text('Report Issue'),
          subtitle: const Text('Email support or open bug report form'),
        ),
        ListTile(
          title: const Text('FAQ'),
          subtitle: const Text('Frequently Asked Questions'),
        ),
        ListTile(
          title: const Text('Privacy Policy'),
          subtitle: const Text('View privacy policy'),
        ),
        ListTile(
          title: Text('Version ${AppConstants.appVersion}'),
        ),
      ],
    );
  }

  String _getThemeDisplayName(String theme) {
    switch (theme) {
      case 'light':
        return 'Light';
      case 'dark':
        return 'Dark';
      case 'system':
      default:
        return 'System Default';
    }
  }

  void _showThemeDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Choose Theme'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            RadioListTile<String>(
              title: const Text('System Default'),
              value: 'system',
              groupValue: _selectedTheme,
              onChanged: (value) {
                _updateTheme(value!);
                Navigator.pop(context);
              },
            ),
            RadioListTile<String>(
              title: const Text('Light'),
              value: 'light',
              groupValue: _selectedTheme,
              onChanged: (value) {
                _updateTheme(value!);
                Navigator.pop(context);
              },
            ),
            RadioListTile<String>(
              title: const Text('Dark'),
              value: 'dark',
              groupValue: _selectedTheme,
              onChanged: (value) {
                _updateTheme(value!);
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _updateTheme(String theme) async {
    await SettingsService.setThemeMode(theme);
    setState(() {
      _selectedTheme = theme;
    });
    
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text('Theme changed to ${_getThemeDisplayName(theme)}'),
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }

  Widget _buildSection({required String sectionTitle, required List<Widget> children}) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            sectionTitle,
            style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),
          ...children,
        ],
      ),
    );
  }
}
