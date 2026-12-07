import 'package:flutter/material.dart';
import 'package:minimal_shopping_app_ui/core/app_colors.dart';

class AppTextStyles {
  static const _fontFamily = 'Inter';

  static const searchHint = TextStyle(fontFamily: _fontFamily, fontWeight: .w500, fontSize: 16, color: AppColors.textMuted);
  static const category = TextStyle(fontFamily: _fontFamily, fontWeight: .w500, fontSize: 18, color: AppColors.textTertiary);
  static const categorySelected = TextStyle(fontFamily: _fontFamily, fontWeight: .w500, fontSize: 18, color: AppColors.textPrimary);
  static const sectionTitle = TextStyle(fontFamily: _fontFamily, fontWeight: .w600, fontSize: 22, color: AppColors.textPrimary);
  static const sectionTitleSmall = TextStyle(fontFamily: _fontFamily, fontWeight: .w600, fontSize: 20, color: AppColors.textPrimary);
  static const seeAll = TextStyle(fontFamily: _fontFamily, fontWeight: .w400, fontSize: 15, color: AppColors.textSecondary);
  static const seeAllMedium = TextStyle(fontFamily: _fontFamily, fontWeight: .w500, fontSize: 16, color: AppColors.textHint);
  static const productCategory = TextStyle(fontFamily: _fontFamily, fontWeight: .w400, fontSize: 14, color: AppColors.textSecondary);
  static const productName = TextStyle(fontFamily: _fontFamily, fontWeight: .w500, fontSize: 18, color: AppColors.textPrimary);
  static const productPrice = TextStyle(fontFamily: _fontFamily, fontWeight: .w700, fontSize: 18, color: AppColors.textPrimary);
  static const originalPrice = TextStyle(fontFamily: _fontFamily, fontWeight: .w500, fontSize: 16, color: AppColors.textSecondary, decoration: .lineThrough, decorationColor: AppColors.strike);
  static const navLabel = TextStyle(fontFamily: _fontFamily, fontWeight: .w600, fontSize: 16, color: AppColors.white);
  static const screenTitle = TextStyle(fontFamily: _fontFamily, fontWeight: .w600, fontSize: 20, color: AppColors.textPrimary);
  static const detailsName = TextStyle(fontFamily: _fontFamily, fontWeight: .w700, fontSize: 22, color: AppColors.textPrimary);
  static const detailsCategory = TextStyle(fontFamily: _fontFamily, fontWeight: .w400, fontSize: 18, color: AppColors.textSecondary);
  static const detailsPrice = TextStyle(fontFamily: _fontFamily, fontWeight: .w600, fontSize: 26, color: AppColors.textPrimary);
  static const sizeLabel = TextStyle(fontFamily: _fontFamily, fontWeight: .w500, fontSize: 16, color: AppColors.textTertiary);
  static const sizeSelected = TextStyle(fontFamily: _fontFamily, fontWeight: .w500, fontSize: 16, color: AppColors.textPrimary);
  static const description = TextStyle(fontFamily: _fontFamily, fontWeight: .w500, fontSize: 16, color: AppColors.textSecondary);
  static const learnMore = TextStyle(fontFamily: _fontFamily, fontWeight: .w600, fontSize: 16, color: AppColors.textPrimary);
  static const button = TextStyle(fontFamily: _fontFamily, fontWeight: .w500, fontSize: 16, color: AppColors.textPrimary);
  static const buttonAccent = TextStyle(fontFamily: _fontFamily, fontWeight: .w600, fontSize: 16, color: AppColors.accentText);
  static const cartName = TextStyle(fontFamily: _fontFamily, fontWeight: .w600, fontSize: 18, color: AppColors.textPrimary);
  static const cartCategory = TextStyle(fontFamily: _fontFamily, fontWeight: .w400, fontSize: 13, color: AppColors.textSecondary);
  static const cartPrice = TextStyle(fontFamily: _fontFamily, fontWeight: .w600, fontSize: 22, color: AppColors.textPrimary);
  static const qty = TextStyle(fontFamily: _fontFamily, fontWeight: .w500, fontSize: 16, color: AppColors.textPrimary);
  static const promoHint = TextStyle(fontFamily: _fontFamily, fontWeight: .w500, fontSize: 18, color: AppColors.textMuted);
  static const summaryLabel = TextStyle(fontFamily: _fontFamily, fontWeight: .w500, fontSize: 16, color: AppColors.textHint);
  static const summaryValue = TextStyle(fontFamily: _fontFamily, fontWeight: .w600, fontSize: 18, color: AppColors.textPrimary);
}
