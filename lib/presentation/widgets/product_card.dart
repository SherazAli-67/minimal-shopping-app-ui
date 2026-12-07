import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:minimal_shopping_app_ui/constants/number_constant.dart';
import 'package:minimal_shopping_app_ui/core/app_colors.dart';
import 'package:minimal_shopping_app_ui/core/app_textstyles.dart';
import 'package:minimal_shopping_app_ui/core/asset_res.dart';
import 'package:minimal_shopping_app_ui/core/models/product_model.dart';

class ProductCard extends StatelessWidget {
  final ProductModel product;
  final VoidCallback? onTap;
  final VoidCallback? onFavorite;

  const ProductCard({
    super.key,
    required this.product,
    this.onTap,
    this.onFavorite,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        spacing: NumberConstant.productCardGap,
        crossAxisAlignment: .start,
        children: [
          AspectRatio(
            aspectRatio: NumberConstant.productImageAspect,
            child: Container(
              decoration: BoxDecoration(color: AppColors.card, borderRadius: .circular(NumberConstant.cardRadius),),
              clipBehavior: .hardEdge,
              child: Stack(
                children: [
                  Positioned.fill(child: Image.asset(product.imagePath, fit: .contain,)),
                  Positioned(
                    top: 8,
                    right: 8,
                    child: GestureDetector(
                      onTap: onFavorite,
                      child: Container(
                        decoration: BoxDecoration(color: AppColors.iconCircle, borderRadius: .circular(16),),
                        padding: .all(NumberConstant.favIconPadding),
                        child: SvgPicture.asset(AssetRes.icHeart, colorFilter: .mode(AppColors.white, .srcIn),),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          Column(
            spacing: 5,
            crossAxisAlignment: .start,
            children: [
              Text(product.category, style: AppTextStyles.productCategory, maxLines: 1, overflow: .ellipsis,),
              Text(product.name, style: AppTextStyles.productName, maxLines: 1, overflow: .ellipsis,),
            ],
          ),
          Row(
            spacing: 16,
            children: [
              Text('\$ ${product.price.toStringAsFixed(2)}', style: AppTextStyles.productPrice,),
              Text('\$ ${product.originalPrice.toStringAsFixed(2)}', style: AppTextStyles.originalPrice,),
            ],
          ),
        ],
      ),
    );
  }
}
