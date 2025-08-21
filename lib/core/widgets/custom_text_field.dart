import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:ionicons/ionicons.dart';
import 'package:santoto/config/config.dart';

class CustomTextField extends StatelessWidget {
  final List<TextInputFormatter> formatters;
  final String hintText;
  final Icon? prefixIcon;
  final Icon? suffixIcon;
  final bool fromPassword;
  final TextInputType textInputType;
  final bool? obscureText;
  final Function(bool value)? showPassword;
  final String? errorText;
  final TextEditingController controller;
  final FocusNode? focusNode;
  final bool enabled;
  final bool readOnly;
  final int? maxLines;
  final int? minLines;
  final int? maxLength;
  final String? Function(String?)? validator;
  final Function(String value)? onChange;
  final bool autoFocus;
  final EdgeInsets contentPadding;
  final TextStyle? hintStyle;
  final TextStyle? textStyle;
  final double borderRadius;
  final Color? borderColor;
  final Color? borderErrorColor;
  final Color? borderFocusColor;
  final Color? cursorColor;
  final bool showUnderlineBorder;
  final Color? fillColor;
  const CustomTextField({super.key,
    required this.hintText,
    required this.controller,
    this.formatters = const [],
    this.prefixIcon,
    this.fromPassword = false,
    this.textInputType = TextInputType.text,
    this.obscureText,
    this.showPassword,
    this.errorText,
    this.focusNode,
    this.enabled = true,
    this.readOnly = false,
    this.validator,
    this.onChange,
    this.maxLines,
    this.minLines,
    this.maxLength,
    this.contentPadding = const EdgeInsets.symmetric(
      horizontal: 16,
      vertical: 12,
    ),
    this.hintStyle,
    this.textStyle,
    this.autoFocus = false, this.suffixIcon, this.borderRadius = 8, this.borderColor,
    this.showUnderlineBorder = true, this.borderErrorColor, this.borderFocusColor, this.cursorColor, this.fillColor,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      focusNode: focusNode,
      keyboardType: textInputType,
      obscureText: obscureText ?? false,
      enabled: enabled,
      readOnly: readOnly,
      validator: validator,
      onChanged: onChange,
      maxLines: maxLines??1,
      minLines: minLines??1,
      maxLength: maxLength,
      inputFormatters: formatters,
      autofocus: autoFocus,
      style:textStyle ?? TextStyles.poppins(size: 14,color:enabled ? Colors.black : AppColors.gray),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: hintStyle ?? TextStyles.poppins(size: 14,color: AppColors.gray.withValues(alpha: .4)),
        prefixIcon: prefixIcon,
        suffixIcon: fromPassword ? IconButton(
          onPressed: ()=>showPassword!(!obscureText!),
          icon: Padding(
            padding: const EdgeInsets.only(right: 12),
            child: Icon(
              obscureText! ? Ionicons.eye_off :Ionicons.eye_outline,
              size: 25,
              color: obscureText! ? AppColors.gray : AppColors.blueThird,
            ),
          ),
        ) : suffixIcon,
        contentPadding: contentPadding,
        filled: true,
        enabled: enabled,
        fillColor: fillColor??Colors.white,
        errorText: errorText,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          borderSide: BorderSide(color: borderColor ?? Colors.white),
        ),
        enabledBorder: showUnderlineBorder ? UnderlineInputBorder(
          borderSide: BorderSide(color: controller.text.isNotEmpty ? AppColors.bluePrimary : AppColors.gray3,width: 1),
        ) : OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          borderSide: BorderSide(color: borderColor ?? Colors.white),
        ),
        focusedBorder: showUnderlineBorder ? UnderlineInputBorder(
          borderSide: BorderSide(color: AppColors.bluePrimary, width: 1),
        ) : OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          borderSide: BorderSide(color: borderFocusColor ?? Colors.white),
        ),
        disabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          borderSide: BorderSide(color: borderFocusColor ?? Colors.white),
        ),
        errorBorder: showUnderlineBorder ? UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.red,width: 1),
        ) : OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          borderSide: BorderSide(color: borderErrorColor ?? Colors.white),
        ),
        focusedErrorBorder: showUnderlineBorder ? UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.red, width: 1),
        ) : OutlineInputBorder(
          borderRadius: BorderRadius.circular(borderRadius),
          borderSide: BorderSide(color: borderErrorColor ?? Colors.white),
        ),
      ),
      cursorColor: cursorColor ?? Colors.black,
    );
  }
}
