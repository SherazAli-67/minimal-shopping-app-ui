import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:minimal_shopping_app_ui/core/app_colors.dart';
import 'package:minimal_shopping_app_ui/constants/number_constant.dart';

class CircleIconButton extends StatelessWidget {
  final String iconPath;
  final VoidCallback? onTap;
  final Color? backgroundColor;
  final Color? borderColor;
  final Color? iconColor;
  final EdgeInsetsGeometry padding;

  const CircleIconButton({
    super.key,
    required this.iconPath,
    this.onTap,
    this.backgroundColor,
    this.borderColor,
    this.iconColor,
    this.padding = const .all(NumberConstant.iconActionPaddingH),
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: backgroundColor ?? Colors.transparent,
          shape: .circle,
          border: .all(color: borderColor ?? AppColors.border),
        ),
        padding: padding,
        child: SvgPicture.asset(iconPath, colorFilter: iconColor == null ? null : .mode(iconColor!, .srcIn),),
      ),
    );
  }
}
