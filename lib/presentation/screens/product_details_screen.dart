import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:minimal_shopping_app_ui/constants/number_constant.dart';
import 'package:minimal_shopping_app_ui/constants/string_const.dart';
import 'package:minimal_shopping_app_ui/core/app_colors.dart';
import 'package:minimal_shopping_app_ui/core/app_data.dart';
import 'package:minimal_shopping_app_ui/core/app_textstyles.dart';
import 'package:minimal_shopping_app_ui/core/asset_res.dart';
import 'package:minimal_shopping_app_ui/core/models/product_model.dart';
import 'package:minimal_shopping_app_ui/presentation/providers/product_details_provider.dart';
import 'package:minimal_shopping_app_ui/presentation/widgets/circle_icon_button.dart';
import 'package:minimal_shopping_app_ui/presentation/widgets/product_card.dart';
import 'package:minimal_shopping_app_ui/presentation/widgets/section_header.dart';
import 'package:minimal_shopping_app_ui/routing/router.dart';

class ProductDetailsScreen extends StatelessWidget {
  final String productId;

  const ProductDetailsScreen({super.key, required this.productId});

  @override
  Widget build(BuildContext context) {
    final product = AppData.productById(productId);
    return ChangeNotifierProvider(
      create: (_) => ProductDetailsProvider(isFavorite: product.isFavorite),
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: .fromLTRB(NumberConstant.horizontalPadding, 12, NumberConstant.horizontalPadding, 0),
            child: Column(
              children: [
                _buildAppBar(context),
                Expanded(
                  child: SingleChildScrollView(
                    padding: .only(bottom: 16),
                    child: Column(
                      spacing: 20,
                      crossAxisAlignment: .start,
                      children: [
                        _buildHeroImage(product),
                        _buildProductInfo(product),
                        _buildSizeSection(),
                        _buildDescription(product),
                        _buildSimilarProducts(context, product),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
        bottomNavigationBar: _buildBottomActions(context),
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return Row(
      children: [
        CircleIconButton(iconPath: AssetRes.icBack, iconColor: AppColors.white, onTap: () => context.pop(), padding: .all(9),),
        Expanded(child: Text(StringConst.productDetails, style: AppTextStyles.screenTitle, textAlign: .center,),),
        CircleIconButton(iconPath: AssetRes.icShare, iconColor: AppColors.white, padding: .all(13),),
      ],
    );
  }

  Widget _buildHeroImage(ProductModel product) {
    return Consumer<ProductDetailsProvider>(
      builder: (context, provider, _) {
        final images = [product.imagePath, AssetRes.product2, AssetRes.product3, AssetRes.product4, AssetRes.product5];
        return AspectRatio(
          aspectRatio: NumberConstant.heroImageAspect,
          child: Container(
            decoration: BoxDecoration(color: AppColors.card, borderRadius: .circular(NumberConstant.cardRadius),),
            clipBehavior: .hardEdge,
            child: Stack(
              children: [
                PageView.builder(
                  itemCount: images.length,
                  onPageChanged: provider.setCarouselIndex,
                  itemBuilder: (context, index) => Image.asset(images[index], fit: .contain,),
                ),
                Positioned(
                  left: 0,
                  right: 0,
                  bottom: 0,
                  child: Container(
                    height: 80,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: .topCenter,
                        end: .bottomCenter,
                        colors: [AppColors.card.withValues(alpha: 0), AppColors.card.withValues(alpha: 0.8)],
                      ),
                    ),
                  ),
                ),
                Positioned(
                  bottom: 12,
                  left: 0,
                  right: 0,
                  child: Row(
                    spacing: 5,
                    mainAxisAlignment: .center,
                    children: List.generate(
                      images.length,
                      (index) => Container(
                        width: provider.carouselIndex == index ? 15 : 5,
                        height: 5,
                        decoration: BoxDecoration(
                          color: provider.carouselIndex == index ? AppColors.textPrimary : AppColors.textPrimary.withValues(alpha: 0.15),
                          borderRadius: .circular(42),
                          border: .all(color: AppColors.textPrimary, width: 0.5),
                        ),
                      ),
                    ),
                  ),
                ),
                Positioned(
                  right: 10,
                  bottom: 20,
                  child: GestureDetector(
                    onTap: provider.toggleFavorite,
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
        );
      },
    );
  }

  Widget _buildProductInfo(ProductModel product) {
    return Row(
      crossAxisAlignment: .start,
      children: [
        Expanded(
          child: Column(
            spacing: 5,
            crossAxisAlignment: .start,
            children: [
              Text(product.name, style: AppTextStyles.detailsName,),
              Text(product.category, style: AppTextStyles.detailsCategory,),
            ],
          ),
        ),
        Text('\$ ${product.price.toStringAsFixed(2)}', style: AppTextStyles.detailsPrice,),
      ],
    );
  }

  Widget _buildSizeSection() {
    return Column(
      spacing: 16,
      children: [
        Row(
          children: [
            Expanded(child: Text(StringConst.selectSize, style: AppTextStyles.sectionTitleSmall,),),
            Text(StringConst.sizeChart, style: AppTextStyles.seeAllMedium,),
          ],
        ),
        Consumer<ProductDetailsProvider>(
          builder: (context, provider, _) {
            return Row(
              spacing: 15,
              children: List.generate(AppData.sizes.length, (index) {
                final selected = provider.selectedSizeIndex == index;
                return Expanded(
                  child: GestureDetector(
                    onTap: () => provider.selectSize(index),
                    child: Container(
                      decoration: BoxDecoration(
                        color: selected ? AppColors.chipSelected : AppColors.surface,
                        shape: .circle,
                      ),
                      padding: .symmetric(vertical: NumberConstant.sizeOptionPadding),
                      alignment: .center,
                      child: Text(AppData.sizes[index], style: selected ? AppTextStyles.sizeSelected : AppTextStyles.sizeLabel,),
                    ),
                  ),
                );
              }),
            );
          },
        ),
      ],
    );
  }

  Widget _buildDescription(ProductModel product) {
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(text: product.description, style: AppTextStyles.description,),
          TextSpan(text: StringConst.learnMore, style: AppTextStyles.learnMore,),
        ],
      ),
    );
  }

  Widget _buildSimilarProducts(BuildContext context, ProductModel product) {
    final similar = AppData.products.where((p) => p.id != product.id).take(2).toList();
    return Column(
      spacing: 16,
      children: [
        SectionHeader(title: StringConst.similarProducts, titleStyle: AppTextStyles.sectionTitleSmall, seeAllStyle: AppTextStyles.seeAllMedium, showChevron: false,),
        Row(
          spacing: NumberConstant.productGridGap,
          crossAxisAlignment: .start,
          children: similar.map((p) => Expanded(
            child: ProductCard(
              product: p,
              onTap: () => context.push(NamedRoutes.productDetails.routeName.replaceFirst(':id', p.id)),
            ),
          ),).toList(),
        ),
      ],
    );
  }

  Widget _buildBottomActions(BuildContext context) {
    return SafeArea(
      top: false,
      child: Column(
        mainAxisSize: .min,
        children: [
          Container(
            decoration: BoxDecoration(
              color: AppColors.card,
              boxShadow: [BoxShadow(color: AppColors.white.withValues(alpha: 0.12), blurRadius: 24),],
            ),
            padding: .fromLTRB(NumberConstant.horizontalPadding, 16, NumberConstant.horizontalPadding, 16),
            child: Row(
              spacing: 16,
              children: [
                Expanded(
                  child: GestureDetector(
                    onTap: () => context.push(NamedRoutes.cart.routeName),
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppColors.buttonSecondary,
                        borderRadius: .circular(NumberConstant.buttonRadius),
                        border: .all(color: AppColors.buttonSecondaryBorder),
                      ),
                      padding: .symmetric(vertical: 18),
                      alignment: .center,
                      child: Text(StringConst.addToCart, style: AppTextStyles.button,),
                    ),
                  ),
                ),
                Expanded(
                  child: GestureDetector(
                    onTap: () => context.push(NamedRoutes.cart.routeName),
                    child: Container(
                      decoration: BoxDecoration(
                        color: AppColors.accent,
                        borderRadius: .circular(NumberConstant.buttonRadius),
                        border: .all(color: AppColors.accent),
                      ),
                      padding: .symmetric(vertical: 18),
                      alignment: .center,
                      child: Text(StringConst.buyNow, style: AppTextStyles.buttonAccent,),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
