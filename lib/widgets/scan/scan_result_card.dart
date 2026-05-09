import 'package:flutter/material.dart';
import '../../core/constants/app_colors.dart';

/// Card widget for displaying a scan result.
class ScanResultCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String type;
  final DateTime timestamp;
  final VoidCallback? onTap;

  const ScanResultCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.type,
    required this.timestamp,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final icon = type == 'scan_ingredients'
        ? Icons.camera_alt
        : type == 'scan_ocr'
            ? Icons.text_fields
            : Icons.restaurant;

    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: ListTile(
        onTap: onTap,
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: AppColors.primary.withOpacity(0.1),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: AppColors.primary),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.w600),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        subtitle: Text(
          subtitle,
          maxLines: 2,
          overflow: TextOverflow.ellipsis,
        ),
        trailing: Text(
          _formatTime(timestamp),
          style: Theme.of(context).textTheme.bodySmall,
        ),
      ),
    );
  }

  String _formatTime(DateTime dt) {
    final now = DateTime.now();
    final diff = now.difference(dt);
    if (diff.inMinutes < 60) return '${diff.inMinutes}m ago';
    if (diff.inHours < 24) return '${diff.inHours}h ago';
    return '${diff.inDays}d ago';
  }
}
