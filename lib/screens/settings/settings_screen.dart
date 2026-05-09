import 'dart:io' show Platform;
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:firebase_auth/firebase_auth.dart';
import '../../core/constants/app_colors.dart';
import '../../core/constants/app_routes.dart';
import '../../core/constants/app_strings.dart';
import '../../core/utils/helpers.dart';
import '../../providers/theme_provider.dart';
import '../../providers/language_provider.dart';
import '../../providers/settings_provider.dart';
import '../../providers/history_provider.dart';
import '../../services/notifications/notification_service.dart';
import '../../services/firebase/firebase_auth_service.dart';

/// Settings screen for managing app preferences.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  /// Whether Firebase Auth is available on this platform.
  static bool get _firebaseAuthAvailable {
    if (kIsWeb) return true;
    return Platform.isAndroid || Platform.isIOS;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.settings)),
      body: Consumer3<ThemeProvider, LanguageProvider, SettingsProvider>(
        builder: (context, themeProvider, langProvider, settingsProvider, _) {
          return ListView(
            padding: const EdgeInsets.all(16),
            children: [
              // Appearance section
              _SectionHeader(title: 'Appearance'),
              Card(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)),
                child: Column(
                  children: [
                    // Theme mode
                    ListTile(
                      leading: Icon(
                        themeProvider.isDarkMode
                            ? Icons.dark_mode
                            : Icons.light_mode,
                        color: AppColors.primary,
                      ),
                      title: const Text('Theme'),
                      subtitle: Text(themeProvider.themeMode.name.capitalize()),
                      trailing: SegmentedButton<ThemeMode>(
                        segments: const [
                          ButtonSegment(
                              value: ThemeMode.light,
                              icon: Icon(Icons.light_mode, size: 18)),
                          ButtonSegment(
                              value: ThemeMode.system,
                              icon: Icon(Icons.brightness_auto, size: 18)),
                          ButtonSegment(
                              value: ThemeMode.dark,
                              icon: Icon(Icons.dark_mode, size: 18)),
                        ],
                        selected: {themeProvider.themeMode},
                        onSelectionChanged: (modes) {
                          themeProvider.setThemeMode(modes.first);
                        },
                        style: ButtonStyle(
                          visualDensity: VisualDensity.compact,
                        ),
                      ),
                    ),

                    const Divider(height: 1),

                    // Language selector
                    ListTile(
                      leading: const Icon(Icons.language,
                          color: AppColors.primary),
                      title: const Text(AppStrings.language),
                      subtitle: Text(
                          Helpers.getLanguageName(langProvider.languageCode)),
                      trailing: DropdownButton<String>(
                        value: langProvider.languageCode,
                        underline: const SizedBox(),
                        items: LanguageProvider.supportedLanguages
                            .map((lang) => DropdownMenuItem(
                                  value: lang['code'],
                                  child: Text(
                                      '${lang['flag']} ${lang['name']}'),
                                ))
                            .toList(),
                        onChanged: (code) {
                          if (code != null) langProvider.setLanguage(code);
                        },
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Feedback section
              _SectionHeader(title: 'Feedback'),
              Card(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)),
                child: Column(
                  children: [
                    SwitchListTile(
                      secondary: const Icon(Icons.volume_up,
                          color: AppColors.primary),
                      title: const Text(AppStrings.soundEffects),
                      subtitle: const Text('Play sounds on scan'),
                      value: settingsProvider.soundEnabled,
                      onChanged: (_) => settingsProvider.toggleSound(),
                    ),
                    const Divider(height: 1),
                    SwitchListTile(
                      secondary: const Icon(Icons.vibration,
                          color: AppColors.primary),
                      title: const Text(AppStrings.vibration),
                      subtitle: const Text('Vibrate on scan'),
                      value: settingsProvider.vibrationEnabled,
                      onChanged: (_) => settingsProvider.toggleVibration(),
                    ),
                    const Divider(height: 1),
                    SwitchListTile(
                      secondary: const Icon(Icons.notifications,
                          color: AppColors.primary),
                      title: const Text(AppStrings.notifications),
                      subtitle: const Text('Daily recipe reminders'),
                      value: settingsProvider.notificationsEnabled,
                      onChanged: (_) {
                        settingsProvider.toggleNotifications();
                        if (settingsProvider.notificationsEnabled) {
                          // Show a test notification
                          NotificationService().showNotification(
                            id: 0,
                            title: AppStrings.notificationTitle,
                            body: AppStrings.notificationBody,
                          );
                        }
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Data section
              _SectionHeader(title: 'Data'),
              Card(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)),
                child: Column(
                  children: [
                    ListTile(
                      leading: const Icon(Icons.delete_outline,
                          color: Colors.red),
                      title: const Text(AppStrings.clearHistory),
                      subtitle: const Text('Remove all saved data'),
                      onTap: () {
                        showDialog(
                          context: context,
                          builder: (ctx) => AlertDialog(
                            title: const Text(AppStrings.clearHistory),
                            content: const Text(
                                'This will delete all scan history. Continue?'),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(ctx),
                                child: const Text(AppStrings.cancel),
                              ),
                              ElevatedButton(
                                onPressed: () {
                                  Provider.of<HistoryProvider>(context,
                                          listen: false)
                                      .clearHistory();
                                  Navigator.pop(ctx);
                                  Helpers.showSnackBar(
                                      context, 'History cleared');
                                },
                                style: ElevatedButton.styleFrom(
                                    backgroundColor: Colors.red),
                                child: const Text(AppStrings.delete),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),

              // Account section — only shown when Firebase Auth is available (Android/iOS/web)
              if (_firebaseAuthAvailable) ...[
                _SectionHeader(title: 'Account'),
                Card(
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16)),
                  child: Column(
                    children: [
                      ListTile(
                        leading: const Icon(Icons.person,
                            color: AppColors.primary),
                        title: const Text('Logged in as'),
                        subtitle: Text(
                          FirebaseAuth.instance.currentUser?.email ?? 'Unknown',
                          style: const TextStyle(fontWeight: FontWeight.w500),
                        ),
                      ),
                      const Divider(height: 1),
                      ListTile(
                        leading: const Icon(Icons.logout, color: Colors.red),
                        title: const Text('Logout'),
                        subtitle: const Text('Sign out of your account'),
                        onTap: () async {
                          final confirm = await showDialog<bool>(
                            context: context,
                            builder: (ctx) => AlertDialog(
                              title: const Text('Logout'),
                              content: const Text(
                                  'Are you sure you want to sign out?'),
                              actions: [
                                TextButton(
                                  onPressed: () => Navigator.pop(ctx, false),
                                  child: const Text(AppStrings.cancel),
                                ),
                                ElevatedButton(
                                  onPressed: () => Navigator.pop(ctx, true),
                                  style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.red),
                                  child: const Text('Logout'),
                                ),
                              ],
                            ),
                          );
                          if (confirm == true) {
                            await FirebaseAuthService().logout();
                          }
                        },
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
              ],
              const SizedBox(height: 20),

              // About section
              _SectionHeader(title: 'Info'),
              Card(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16)),
                child: ListTile(
                  leading:
                      const Icon(Icons.info_outline, color: AppColors.primary),
                  title: const Text(AppStrings.about),
                  subtitle: const Text('About this app'),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () =>
                      Navigator.pushNamed(context, AppRoutes.about),
                ),
              ),
              const SizedBox(height: 32),

              // App version
              Center(
                child: Text(
                  '${AppStrings.appName} v1.0.0\n${AppStrings.builtWith}',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ),
              const SizedBox(height: 16),
            ],
          );
        },
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;
  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 4, bottom: 8),
      child: Text(
        title,
        style: Theme.of(context)
            .textTheme
            .titleSmall
            ?.copyWith(
                color: Colors.grey[600], fontWeight: FontWeight.w600),
      ),
    );
  }
}

/// Extension to capitalize first letter.
extension StringExtension on String {
  String capitalize() {
    if (isEmpty) return this;
    return '${this[0].toUpperCase()}${substring(1)}';
  }
}
