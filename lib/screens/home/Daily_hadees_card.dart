import 'package:flutter/material.dart';
import 'package:noor_yomi/models/Content_models.dart';
import '../../theme/app_theme.dart';
import 'ornamental_divider.dart';

/// "آج کی حدیث" (Today's Hadees) card — Arabic, Urdu, English, narrator,
/// and Like / Save / Share action row.
class DailyHadeesCard extends StatelessWidget {
  const DailyHadeesCard({
    super.key,
    required this.hadees,
    this.isSaved = false,
    this.isLiked = false,
    this.onLike,
    this.onSave,
    this.onShare,
  });

  final HadeesModel hadees;
  final bool isSaved;
  final bool isLiked;
  final VoidCallback? onLike;
  final VoidCallback? onSave;
  final VoidCallback? onShare;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 4),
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
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 6),
            child: Row(
              children: [
                Container(
                  width: 4,
                  height: 18,
                  decoration: BoxDecoration(
                    color: IslamicColors.deepGreen,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(width: 8),
                const Text(
                  'آج کی حدیث',
                  style: TextStyle(
                    color: IslamicColors.deepGreen,
                    fontWeight: FontWeight.bold,
                    fontSize: 12,
                    letterSpacing: 0.6,
                  ),
                ),
                const Spacer(),
                if (hadees.source.isNotEmpty)
                  Text(
                    hadees.source,
                    style: const TextStyle(
                      color: IslamicColors.mutedText,
                      fontSize: 11,
                    ),
                  ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                if (hadees.arabic.isNotEmpty)
                  Text(
                    hadees.arabic,
                    textAlign: TextAlign.right,
                    textDirection: TextDirection.rtl,
                    style: const TextStyle(
                      fontSize: 20,
                      height: 1.9,
                      color: IslamicColors.inkDark,
                    ),
                  ),
                const OrnamentalDivider(),
                if (hadees.urdu.isNotEmpty)
                  Text(
                    hadees.urdu,
                    textAlign: TextAlign.right,
                    textDirection: TextDirection.rtl,
                    style: const TextStyle(
                      fontSize: 14,
                      height: 1.6,
                      color: IslamicColors.inkBrown,
                    ),
                  ),
                if (hadees.english.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Text(
                    hadees.english,
                    style: const TextStyle(
                      fontSize: 13,
                      color: IslamicColors.mutedText,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
                if (hadees.narrator.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Text(
                    '— ${hadees.narrator}',
                    style: const TextStyle(
                      fontSize: 12,
                      color: IslamicColors.gold,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ],
            ),
          ),
          const Divider(height: 1, color: IslamicColors.cardBorder),
          Row(
            children: [
              _ActionButton(
                icon: isLiked ? Icons.favorite : Icons.favorite_border,
                label: 'Like',
                onTap: onLike,
              ),
              _ActionButton(
                icon: isSaved ? Icons.bookmark : Icons.bookmark_border,
                label: 'Save',
                onTap: onSave,
              ),
              _ActionButton(
                icon: Icons.share_outlined,
                label: 'Share',
                onTap: onShare,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ActionButton extends StatelessWidget {
  const _ActionButton({required this.icon, required this.label, this.onTap});

  final IconData icon;
  final String label;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 16, color: IslamicColors.mutedText),
              const SizedBox(width: 6),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 12,
                  color: IslamicColors.mutedText,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
