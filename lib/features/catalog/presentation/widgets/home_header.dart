import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/theme/theme_controller.dart';
import 'package:e_commerce_app/core/widgets/brand_mark.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const BrandMark(),
        const Spacer(),
        const _ThemeToggleButton(),
        const SizedBox(width: 8),
        _CircleIconButton(
          icon: Icons.person_outline,
          iconSize: AppSizes.profileIconSize,
          semanticLabel: 'Profile',
          onPressed: () => context.go('/settings_view'),
        ),
      ],
    );
  }
}

class _ThemeToggleButton extends StatelessWidget {
  const _ThemeToggleButton();

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<ThemeMode>(
      valueListenable: ThemeController.instance.themeMode,
      builder: (context, mode, _) {
        final bool isDark = mode == ThemeMode.dark;
        final String label = isDark
            ? 'Switch to light mode'
            : 'Switch to dark mode';
        return _CircleIconButton(
          icon: isDark ? Icons.light_mode_outlined : Icons.dark_mode_outlined,
          iconSize: AppSizes.themeToggleIconSize,
          semanticLabel: label,
          tooltip: label,
          onPressed: () => ThemeController.instance.toggle(),
        );
      },
    );
  }
}

class _CircleIconButton extends StatelessWidget {
  const _CircleIconButton({
    required this.icon,
    required this.iconSize,
    required this.semanticLabel,
    required this.onPressed,
    this.tooltip,
  });

  final IconData icon;
  final double iconSize;
  final String semanticLabel;
  final VoidCallback onPressed;
  final String? tooltip;

  @override
  Widget build(BuildContext context) {
    final Widget button = Material(
      color: AppColors.card,
      shape: CircleBorder(
        side: BorderSide(color: AppColors.line, width: AppSizes.borderWidth),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onPressed,
        child: SizedBox.square(
          dimension: AppSizes.iconTouchTarget,
          child: Center(
            child: Icon(
              icon,
              size: iconSize,
              color: AppColors.ink,
              semanticLabel: semanticLabel,
            ),
          ),
        ),
      ),
    );
    return tooltip == null ? button : Tooltip(message: tooltip!, child: button);
  }
}
