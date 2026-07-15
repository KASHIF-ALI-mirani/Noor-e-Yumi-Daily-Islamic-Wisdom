import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

/// The dark-green header with the gold star badge and app name,
/// shared by the sign-up and login screens.
class AuthHeader extends StatelessWidget {
  const AuthHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: AppDimens.headerHeight,
      width: double.infinity,
      decoration: const BoxDecoration(gradient: AppGradients.headerGreen),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 64,
            height: 64,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: AppColors.gold, width: 2),
            ),
            child: const Icon(Icons.star_border, color: AppColors.gold, size: 30),
          ),
          const SizedBox(height: 14),
          const Text('نور یومی', style: AppTextStyles.brandTitle),
          const SizedBox(height: 4),
          const Text('Daily Islamic Wisdom', style: AppTextStyles.brandSubtitle),
        ],
      ),
    );
  }
}