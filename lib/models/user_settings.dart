/// Model representing user preferences/settings.
class UserSettings {
  final bool isDarkMode;
  final bool soundEnabled;
  final bool vibrationEnabled;
  final bool notificationsEnabled;
  final String languageCode;

  UserSettings({
    this.isDarkMode = false,
    this.soundEnabled = true,
    this.vibrationEnabled = true,
    this.notificationsEnabled = true,
    this.languageCode = 'en',
  });

  /// Create a copy with updated fields.
  UserSettings copyWith({
    bool? isDarkMode,
    bool? soundEnabled,
    bool? vibrationEnabled,
    bool? notificationsEnabled,
    String? languageCode,
  }) {
    return UserSettings(
      isDarkMode: isDarkMode ?? this.isDarkMode,
      soundEnabled: soundEnabled ?? this.soundEnabled,
      vibrationEnabled: vibrationEnabled ?? this.vibrationEnabled,
      notificationsEnabled: notificationsEnabled ?? this.notificationsEnabled,
      languageCode: languageCode ?? this.languageCode,
    );
  }

  /// Create from a Map (for JSON deserialization).
  factory UserSettings.fromJson(Map<String, dynamic> json) {
    return UserSettings(
      isDarkMode: json['isDarkMode'] as bool? ?? false,
      soundEnabled: json['soundEnabled'] as bool? ?? true,
      vibrationEnabled: json['vibrationEnabled'] as bool? ?? true,
      notificationsEnabled: json['notificationsEnabled'] as bool? ?? true,
      languageCode: json['languageCode'] as String? ?? 'en',
    );
  }

  /// Convert to a Map (for JSON serialization).
  Map<String, dynamic> toJson() => {
        'isDarkMode': isDarkMode,
        'soundEnabled': soundEnabled,
        'vibrationEnabled': vibrationEnabled,
        'notificationsEnabled': notificationsEnabled,
        'languageCode': languageCode,
      };
}
