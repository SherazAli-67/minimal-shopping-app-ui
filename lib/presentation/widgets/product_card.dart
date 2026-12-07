import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:minimal_shopping_app_ui/constants/number_constant.dart';
import 'package:minimal_shopping_app_ui/core/app_colors.dart';
import 'package:minimal_shopping_app_ui/core/app_textstyles.dart';
import 'package:minimal_shopping_app_ui/core/asset_res.dart';
import 'package:minimal_shopping_app_ui/core/models/product_model.dart';

class ProductCard extends StatefulWidget {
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
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapCancel: () => setState(() => _pressed = false),
      onTapUp: (_) => setState(() => _pressed = false),
      onTap: widget.onTap,
      child: AnimatedScale(
        scale: _pressed && !reduceMotion ? NumberConstant.pressScale : 1,
        duration: Duration(milliseconds: NumberConstant.animFast),
        curve: Curves.easeOut,
        child: Column(
          spacing: NumberConstant.productCardGap,
          crossAxisAlignment: .start,
          children: [
            AspectRatio(
              aspectRatio: NumberConstant.productImageAspect,
              child: Hero(
                tag: 'product-${widget.product.id}',
                child: Material(
                  color: Colors.transparent,
                  child: Container(
                    decoration: BoxDecoration(color: AppColors.card, borderRadius: .circular(NumberConstant.cardRadius),),
                    clipBehavior: .hardEdge,
                    child: Stack(
                      children: [
                        Positioned.fill(child: Image.asset(widget.product.imagePath, fit: .contain,)),
                        Positioned(
                          top: 8,
                          right: 8,
                          child: GestureDetector(
                            onTap: widget.onFavorite,
                            child: Container(
                              decoration: BoxDecoration(color: AppColors.iconCircle, borderRadius: .circular(16),),
                              padding: .all(NumberConstant.favIconPadding),
                              child: SvgPicture.asset(AssetRes.icHeart, colorFilter: .mode(Colors.white, .srcIn),),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            Column(
              spacing: 5,
              crossAxisAlignment: .start,
              children: [
                Text(widget.product.category, style: AppTextStyles.productCategory, maxLines: 1, overflow: .ellipsis,),
                Text(widget.product.name, style: AppTextStyles.productName, maxLines: 1, overflow: .ellipsis,),
              ],
            ),
            Row(
              spacing: 16,
              children: [
                Text('\$ ${widget.product.price.toStringAsFixed(2)}', style: AppTextStyles.productPrice,),
                Text('\$ ${widget.product.originalPrice.toStringAsFixed(2)}', style: AppTextStyles.originalPrice,),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
