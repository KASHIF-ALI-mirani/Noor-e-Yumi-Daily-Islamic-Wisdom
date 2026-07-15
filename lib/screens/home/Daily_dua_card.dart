import 'package:flutter/material.dart';
import 'package:noor_yomi/models/Content_models.dart';
import '../../theme/app_theme.dart';

class DailyDuaCard extends StatelessWidget {
  const DailyDuaCard({super.key, required this.dua});

  final DuaModel dua;

  @override
  Widget build(BuildContext context) {
    return Container(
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
          Text(
            dua.title.isNotEmpty ? dua.title : 'آج کی دعا',
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: IslamicColors.inkDark,
            ),
          ),
          const SizedBox(height: 10),
          if (dua.arabic.isNotEmpty)
            Text(
              dua.arabic,
              textAlign: TextAlign.right,
              textDirection: TextDirection.rtl,
              style: const TextStyle(
                fontSize: 20,
                height: 1.8,
                color: IslamicColors.inkDark,
              ),
            ),
          if (dua.urdu.isNotEmpty) ...[
            const SizedBox(height: 10),
            Text(
              dua.urdu,
              textAlign: TextAlign.right,
              textDirection: TextDirection.rtl,
              style: const TextStyle(
                fontSize: 14,
                color: IslamicColors.inkBrown,
              ),
            ),
          ],
          if (dua.english.isNotEmpty) ...[
            const SizedBox(height: 10),
            Text(
              dua.english,
              style: const TextStyle(
                fontSize: 13,
                color: IslamicColors.mutedText,
                fontStyle: FontStyle.italic,
              ),
            ),
          ],
          if (dua.time.isNotEmpty) ...[
            const SizedBox(height: 12),
            Text(
              dua.time,
              style: const TextStyle(
                fontSize: 12,
                color: IslamicColors.mutedText,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
