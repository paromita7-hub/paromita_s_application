import 'package:flutter/material.dart';

import '../core/app_export.dart';
import './custom_image_view.dart';

/// Custom button widget that supports both text and icon button variants
///
/// Supports multiple button styles including text buttons and circular icon buttons
/// with customizable colors, sizes, and content
///
/// @param variant - The type of button (text or icon)
/// @param text - Button text (required for text variant)
/// @param iconPath - Path to icon image (required for icon variant)
/// @param onPressed - Callback function when button is pressed
/// @param backgroundColor - Background color of the button
/// @param textColor - Color of the button text
/// @param width - Button width
/// @param height - Button height
/// @param borderRadius - Border radius of the button
/// @param fontSize - Font size of the button text
/// @param fontWeight - Font weight of the button text
class CustomButton extends StatelessWidget {
  const CustomButton({
    Key? key,
    required this.variant,
    this.text,
    this.iconPath,
    this.onPressed,
    this.backgroundColor,
    this.textColor,
    this.width,
    this.height,
    this.borderRadius,
    this.fontSize,
    this.fontWeight,
  }) : super(key: key);

  /// The variant type of the button
  final CustomButtonVariant variant;

  /// Button text for text variant
  final String? text;

  /// Icon path for icon variant
  final String? iconPath;

  /// Callback function when button is pressed
  final VoidCallback? onPressed;

  /// Background color of the button
  final Color? backgroundColor;

  /// Text color of the button
  final Color? textColor;

  /// Button width
  final double? width;

  /// Button height
  final double? height;

  /// Border radius of the button
  final double? borderRadius;

  /// Font size of the button text
  final double? fontSize;

  /// Font weight of the button text
  final FontWeight? fontWeight;

  @override
  Widget build(BuildContext context) {
    switch (variant) {
      case CustomButtonVariant.text:
        return _buildTextButton();
      case CustomButtonVariant.icon:
        return _buildIconButton();
    }
  }

  /// Builds text variant of the button
  Widget _buildTextButton() {
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        backgroundColor: backgroundColor ?? appTheme.transparentCustom,
        padding: EdgeInsets.symmetric(
          horizontal: 8.h,
          vertical: 4.h,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(borderRadius?.h ?? 0),
        ),
        minimumSize: Size(
          width?.h ?? 0,
          height?.h ?? 0,
        ),
      ),
      child: Text(
        text ?? '',
        style: TextStyleHelper.instance.textStyle5
            .copyWith(color: textColor ?? appTheme.colorFF2727),
      ),
    );
  }

  /// Builds icon variant of the button
  Widget _buildIconButton() {
    return SizedBox(
      width: width?.h ?? 40.h,
      height: height?.h ?? 40.h,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: backgroundColor ?? appTheme.colorFF8E6C,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(borderRadius?.h ?? 20.h),
          ),
          padding: EdgeInsets.zero,
          elevation: 0,
        ),
        child: CustomImageView(
          imagePath: iconPath ?? '',
          width: 24.h,
          height: 24.h,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}

/// Enum to define different button variants
enum CustomButtonVariant {
  /// Text-based button variant
  text,

  /// Icon-based button variant
  icon,
}
