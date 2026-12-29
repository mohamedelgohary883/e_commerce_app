import 'package:e_commerce_app/core/theme/app_spacing.dart';
import 'package:e_commerce_app/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

class CustomTextFormField extends StatefulWidget {
  const CustomTextFormField({
    super.key,
    required this._controller,
    required this.text,
    this.label,
    this.hint,
    this.validator,
    this.fieldKey,
    this.isPassword = false,
    this.keyboardType,
  });

  final TextEditingController _controller;

  /// Placeholder shown inside the input when [hint] is omitted.
  final String text;

  /// Optional label rendered above the input.
  final String? label;

  /// Optional placeholder distinct from [label]; falls back to [text].
  final String? hint;

  final String? Function(String?)? validator;
  final GlobalKey<FormFieldState<String>>? fieldKey;
  final bool isPassword;
  final TextInputType? keyboardType;

  @override
  State<CustomTextFormField> createState() => _CustomTextFormFieldState();
}

class _CustomTextFormFieldState extends State<CustomTextFormField> {
  bool obscureText = true;

  @override
  Widget build(BuildContext context) {
    final field = TextFormField(
      key: widget.fieldKey,
      obscureText: widget.isPassword ? obscureText : false,
      keyboardType: widget.keyboardType,
      controller: widget._controller,
      decoration: InputDecoration(
        hintText: widget.hint ?? widget.text,
        suffixIcon: widget.isPassword
            ? IconButton(
                icon: Icon(
                  obscureText ? Icons.visibility_off : Icons.visibility,
                ),
                onPressed: () {
                  setState(() {
                    obscureText = !obscureText;
                  });
                },
              )
            : null,
      ),
      validator: widget.validator,
    );

    if (widget.label == null) {
      return field;
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.label!, style: AppTextStyles.label),
        const SizedBox(height: AppSpacing.labelToInputGap),
        field,
      ],
    );
  }
}
