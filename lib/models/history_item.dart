/// Model representing an item in the history.
class HistoryItem {
  final String id;
  final String title;
  final String type; // 'scan_ingredients', 'scan_ocr', 'recipe'
  final String summary;
  final DateTime timestamp;
  final Map<String, dynamic>? data;

  HistoryItem({
    required this.id,
    required this.title,
    required this.type,
    required this.summary,
    DateTime? timestamp,
    this.data,
  }) : timestamp = timestamp ?? DateTime.now();

  /// Create from a Map (for JSON deserialization).
  factory HistoryItem.fromJson(Map<String, dynamic> json) {
    return HistoryItem(
      id: json['id'] as String,
      title: json['title'] as String,
      type: json['type'] as String,
      summary: json['summary'] as String,
      timestamp: DateTime.parse(json['timestamp'] as String),
      data: json['data'] as Map<String, dynamic>?,
    );
  }

  /// Convert to a Map (for JSON serialization).
  Map<String, dynamic> toJson() => {
        'id': id,
        'title': title,
        'type': type,
        'summary': summary,
        'timestamp': timestamp.toIso8601String(),
        'data': data,
      };

  /// Get an icon for the history item type.
  String get typeLabel {
    switch (type) {
      case 'scan_ingredients':
        return '🔍 Ingredient Scan';
      case 'scan_ocr':
        return '📝 Text Scan';
      case 'recipe':
        return '🍳 Recipe';
      default:
        return '📋 Item';
    }
  }
}
