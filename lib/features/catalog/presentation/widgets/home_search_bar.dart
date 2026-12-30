import 'package:e_commerce_app/core/theme/app_colors.dart';
import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

/// Home search field with a 300ms cubit-driven debounce and clear action.
class HomeSearchBar extends StatefulWidget {
  const HomeSearchBar({
    super.key,
    required this.controller,
    required this.onQueryChanged,
    required this.onSubmitted,
    required this.onCleared,
  });

  final TextEditingController controller;
  final ValueChanged<String> onQueryChanged;
  final ValueChanged<String> onSubmitted;
  final VoidCallback onCleared;

  @override
  State<HomeSearchBar> createState() => _HomeSearchBarState();
}

class _HomeSearchBarState extends State<HomeSearchBar> {
  final FocusNode _focusNode = FocusNode();

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  void _clear() {
    widget.controller.clear();
    widget.onCleared();
  }

  void _submit(String value) {
    widget.onSubmitted(value);
    _focusNode.unfocus();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: AppSizes.inputMinHeight,
      padding: const EdgeInsets.symmetric(
        horizontal: AppSpacing.homeSearchHorizontalPadding,
      ),
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: BorderRadius.circular(AppRadii.input),
        border: Border.all(color: AppColors.line, width: AppSizes.borderWidth),
      ),
      child: Row(
        children: [
          Icon(
            Icons.search,
            size: AppSizes.searchIconSize,
            color: AppColors.ink,
          ),
          const SizedBox(width: AppSpacing.homeSearchIconGap),
          Expanded(
            child: TextField(
              controller: widget.controller,
              focusNode: _focusNode,
              onChanged: widget.onQueryChanged,
              onSubmitted: _submit,
              onTapOutside: (_) => _focusNode.unfocus(),
              textInputAction: TextInputAction.search,
              maxLines: 1,
              style: AppTextStyles.body,
              textAlignVertical: TextAlignVertical.center,
              cursorColor: AppColors.emerald,
              decoration: InputDecoration(
                hintText: 'Search accessories',
                hintStyle: AppTextStyles.muted,
                hintMaxLines: 1,
                isCollapsed: true,
                filled: false,
                constraints: const BoxConstraints(minHeight: 0, minWidth: 0),
                contentPadding: EdgeInsets.zero,
                border: InputBorder.none,
                enabledBorder: InputBorder.none,
                focusedBorder: InputBorder.none,
                disabledBorder: InputBorder.none,
                errorBorder: InputBorder.none,
                focusedErrorBorder: InputBorder.none,
              ),
            ),
          ),
          ValueListenableBuilder<TextEditingValue>(
            valueListenable: widget.controller,
            builder: (context, value, child) {
              if (value.text.isEmpty) return const SizedBox.shrink();
              return IconButton(
                onPressed: _clear,
                tooltip: 'Clear search',
                icon: Icon(
                  Icons.close_rounded,
                  size: 20,
                  color: AppColors.muted,
                ),
                padding: EdgeInsets.zero,
                constraints: const BoxConstraints.tightFor(
                  width: 36,
                  height: 36,
                ),
                style: IconButton.styleFrom(
                  fixedSize: const Size.square(36),
                  minimumSize: const Size.square(36),
                  padding: EdgeInsets.zero,
                  tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
