import 'package:flutter/material.dart';
import 'package:noor_yomi/models/Content_models.dart';
import '../../theme/app_theme.dart';

/// "آج کی سنت" (Today's Sunnah) card.
class DailySunnahCard extends StatelessWidget {
  const DailySunnahCard({super.key, required this.sunnah, this.onTap});

  final SunnahModel sunnah;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 4),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: IslamicColors.cardBg,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: IslamicColors.cardBorder),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withAlpha((0.03 * 255).round()),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    gradient: const LinearGradient(
                      colors: [IslamicColors.midGreen, IslamicColors.deepGreen],
                    ),
                  ),
                  child: const Center(
                    child: Text('🌙', style: TextStyle(fontSize: 16)),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'آج کی سنت',
                        style: TextStyle(
                          color: IslamicColors.midGreen,
                          fontWeight: FontWeight.bold,
                          fontSize: 11,
                          letterSpacing: 0.6,
                        ),
                      ),
                      if (sunnah.title.isNotEmpty)
                        Text(
                          sunnah.title,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 13,
                          ),
                        ),
                    ],
                  ),
                ),
                const Icon(
                  Icons.chevron_right,
                  size: 18,
                  color: IslamicColors.mutedText,
                ),
              ],
            ),
            if (sunnah.urdu.isNotEmpty) ...[
              const SizedBox(height: 10),
              Text(
                sunnah.urdu,
                textAlign: TextAlign.right,
                textDirection: TextDirection.rtl,
                style: const TextStyle(
                  fontSize: 14,
                  color: IslamicColors.inkBrown,
                ),
              ),
            ],
            if (sunnah.detail.isNotEmpty) ...[
              const SizedBox(height: 8),
              Text(
                sunnah.detail,
                style: const TextStyle(
                  fontSize: 12,
                  color: IslamicColors.mutedText,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
