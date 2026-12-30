import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/theme/app_text_styles.dart';
import 'package:e_commerce_app/core/utils/motion.dart';
import 'package:e_commerce_app/features/catalog/presentation/product_categories.dart';
import 'package:flutter/material.dart';

/// Real category filters in one horizontally scrolling row.
/// `selectedCategory` is the normalized cubit key.
class HomeCategoryChips extends StatefulWidget {
  const HomeCategoryChips({
    super.key,
    required this.categories,
    required this.selectedCategory,
    required this.onSelected,
  });

  final List<String> categories;
  final String? selectedCategory;
  final ValueChanged<String?> onSelected;

  @override
  State<HomeCategoryChips> createState() => _HomeCategoryChipsState();
}

class _HomeCategoryChipsState extends State<HomeCategoryChips> {
  static const String _allKey = '__all__';

  final Map<String, GlobalKey> _chipKeys = <String, GlobalKey>{};
  bool _skipNextReveal = false;

  @override
  void initState() {
    super.initState();
    if (widget.selectedCategory != null) _scheduleReveal();
  }

  @override
  void didUpdateWidget(covariant HomeCategoryChips oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedCategory != widget.selectedCategory &&
        !_skipNextReveal) {
      _scheduleReveal();
    }
  }

  GlobalKey _keyFor(String? category) {
    return _chipKeys.putIfAbsent(category ?? _allKey, () => GlobalKey());
  }

  void _scheduleReveal() {
    WidgetsBinding.instance.addPostFrameCallback((_) => _revealSelected());
  }

  void _revealSelected() {
    if (!mounted) return;
    final GlobalKey? key = _chipKeys[widget.selectedCategory ?? _allKey];
    final BuildContext? chipContext = key?.currentContext;
    if (chipContext == null) return;
    Scrollable.ensureVisible(
      chipContext,
      alignment: 0.5,
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOutCubic,
    );
  }

  void _handleTap(String? category) {
    _skipNextReveal = true;
    widget.onSelected(category);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _skipNextReveal = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          _CategoryChip(
            key: _keyFor(null),
            label: 'All',
            selected: widget.selectedCategory == null,
            onTap: () => _handleTap(null),
          ),
          for (final String name in widget.categories) ...[
            const SizedBox(width: AppSpacing.homeChipGap),
            _CategoryChip(
              key: _keyFor(normalizeCategory(name)),
              label: name,
              selected: widget.selectedCategory == normalizeCategory(name),
              onTap: () => _handleTap(name),
            ),
          ],
        ],
      ),
    );
  }
}

class _CategoryChip extends StatelessWidget {
  const _CategoryChip({
    super.key,
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final Color backgroundColor = selected
        ? AppColors.pineSurface
        : AppColors.card;
    final Color foregroundColor = selected ? AppColors.onPine : AppColors.ink;
    final Color borderColor = selected ? AppColors.pineSurface : AppColors.line;
    final Duration duration = reduceMotion(context)
        ? Duration.zero
        : const Duration(milliseconds: 200);

    return Semantics(
      button: true,
      selected: selected,
      child: AnimatedContainer(
        duration: duration,
        curve: Curves.easeOut,
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(AppRadii.pill),
          border: Border.all(color: borderColor, width: AppSizes.borderWidth),
        ),
        clipBehavior: Clip.antiAlias,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            customBorder: const StadiumBorder(),
            child: Container(
              height: AppSizes.categoryChipHeight,
              padding: const EdgeInsets.symmetric(
                horizontal: AppSpacing.categoryChipHorizontalPadding,
              ),
              child: Center(
                widthFactor: 1,
                child: AnimatedDefaultTextStyle(
                  duration: duration,
                  curve: Curves.easeOut,
                  style: AppTextStyles.label.copyWith(color: foregroundColor),
                  child: Text(
                    label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
