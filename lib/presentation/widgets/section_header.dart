import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:minimal_shopping_app_ui/constants/string_const.dart';
import 'package:minimal_shopping_app_ui/core/app_colors.dart';
import 'package:minimal_shopping_app_ui/core/app_textstyles.dart';
import 'package:minimal_shopping_app_ui/core/asset_res.dart';

class SectionHeader extends StatelessWidget {
  final String title;
  final TextStyle? titleStyle;
  final TextStyle? seeAllStyle;
  final bool showChevron;
  final VoidCallback? onSeeAll;

  const SectionHeader({
    super.key,
    required this.title,
    this.titleStyle,
    this.seeAllStyle,
    this.showChevron = true,
    this.onSeeAll,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Text(title, style: titleStyle ?? AppTextStyles.sectionTitle,)),
        GestureDetector(
          onTap: onSeeAll,
          child: Row(
            spacing: 5,
            children: [
              Text(StringConst.seeAll, style: seeAllStyle ?? AppTextStyles.seeAll,),
              if (showChevron) SvgPicture.asset(AssetRes.icChevron, colorFilter: .mode(AppColors.textSecondary, .srcIn),),
            ],
          ),
        ),
      ],
    );
  }
}
