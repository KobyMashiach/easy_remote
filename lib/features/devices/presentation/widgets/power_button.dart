import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/constants/app_motion.dart';
import '../../../../core/constants/app_shadows.dart';

class PowerButton extends StatelessWidget {
  final bool on;
  final Color accent;
  final VoidCallback? onTap;
  final double size;
  final String semanticLabel;

  const PowerButton({
    super.key,
    required this.on,
    required this.accent,
    required this.onTap,
    required this.semanticLabel,
    this.size = 72,
  });

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      toggled: on,
      label: semanticLabel,
      child: GestureDetector(
        onTap: onTap == null
            ? null
            : () {
                HapticFeedback.mediumImpact();
                onTap!();
              },
        child: AnimatedContainer(
          duration: AppMotion.fade(context, AppMotion.standard),
          curve: AppMotion.easeOut,
          width: size,
          height: size,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: on ? accent : AppColors.surface,
            boxShadow: on ? AppShadows.glow(accent) : AppShadows.card,
          ),
          child: Icon(
            Icons.power_settings_new_rounded,
            size: size * 0.42,
            color: on ? Colors.white : AppColors.inkSecondary,
          ),
        ),
      ),
    );
  }
}
