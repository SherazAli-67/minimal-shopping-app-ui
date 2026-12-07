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
              spacing: 20,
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
          child: Hero(
            tag: 'product-${product.id}',
            child: Material(
              color: Colors.transparent,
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
                          (index) {
                            final active = provider.carouselIndex == index;
                            return AnimatedContainer(
                              duration: Duration(milliseconds: NumberConstant.animFast),
                              curve: Curves.easeOut,
                              width: active ? 15 : 5,
                              height: 5,
                              decoration: BoxDecoration(
                                color: active ? AppColors.textPrimary : AppColors.textPrimary.withValues(alpha: 0.15),
                                borderRadius: .circular(42),
                                border: .all(color: AppColors.textPrimary, width: 0.5),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                    Positioned(
                      right: 10,
                      bottom: 20,
                      child: _FavoriteButton(isFavorite: provider.isFavorite, onTap: provider.toggleFavorite,),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildProductInfo(ProductModel product) {
    return _FadeSlideIn(
      delay: Duration(milliseconds: NumberConstant.animStagger),
      child: Row(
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
      ),
    );
  }

  Widget _buildSizeSection() {
    return _FadeSlideIn(
      delay: Duration(milliseconds: NumberConstant.animStagger * 2),
      child: Column(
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
                      child: AnimatedContainer(
                        duration: Duration(milliseconds: NumberConstant.animNormal),
                        curve: Curves.easeOut,
                        decoration: BoxDecoration(
                          color: selected ? AppColors.chipSelected : AppColors.surface,
                          shape: .circle,
                          boxShadow: selected
                              ? [BoxShadow(color: AppColors.white.withValues(alpha: 0.08), blurRadius: 8)]
                              : null,
                        ),
                        padding: .symmetric(vertical: NumberConstant.sizeOptionPadding),
                        alignment: .center,
                        child: AnimatedDefaultTextStyle(
                          duration: Duration(milliseconds: NumberConstant.animNormal),
                          curve: Curves.easeOut,
                          style: selected ? AppTextStyles.sizeSelected : AppTextStyles.sizeLabel,
                          child: Text(AppData.sizes[index]),
                        ),
                      ),
                    ),
                  );
                }),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildDescription(ProductModel product) {
    return _FadeSlideIn(
      delay: Duration(milliseconds: NumberConstant.animStagger * 3),
      child: Text.rich(
        TextSpan(
          children: [
            TextSpan(text: product.description, style: AppTextStyles.description,),
            TextSpan(text: StringConst.learnMore, style: AppTextStyles.learnMore,),
          ],
        ),
      ),
    );
  }

  Widget _buildSimilarProducts(BuildContext context, ProductModel product) {
    final similar = AppData.products.where((p) => p.id != product.id).take(2).toList();
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    return Column(
      spacing: 16,
      children: [
        SectionHeader(title: StringConst.similarProducts, titleStyle: AppTextStyles.sectionTitleSmall, seeAllStyle: AppTextStyles.seeAllMedium, showChevron: false,),
        Row(
          spacing: NumberConstant.productGridGap,
          crossAxisAlignment: .start,
          children: List.generate(similar.length, (index) {
            final p = similar[index];
            final card = ProductCard(
              product: p,
              onTap: () => context.push(NamedRoutes.productDetails.routeName.replaceFirst(':id', p.id)),
            );
            return Expanded(
              child: reduceMotion
                  ? card
                  : _FadeSlideIn(
                      delay: Duration(milliseconds: NumberConstant.animStagger * (4 + index)),
                      child: card,
                    ),
            );
          }),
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
          _CtaSlideIn(
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.card,
                boxShadow: [BoxShadow(color: AppColors.white.withValues(alpha: 0.12), blurRadius: 24),],
              ),
              padding: .fromLTRB(NumberConstant.horizontalPadding, 16, NumberConstant.horizontalPadding, 16),
              child: Row(
                spacing: 16,
                children: [
                  Expanded(
                    child: _PressableScale(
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
                    child: _PressableScale(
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
          ),
        ],
      ),
    );
  }
}

class _FavoriteButton extends StatefulWidget {
  final bool isFavorite;
  final VoidCallback onTap;

  const _FavoriteButton({required this.isFavorite, required this.onTap});

  @override
  State<_FavoriteButton> createState() => _FavoriteButtonState();
}

class _FavoriteButtonState extends State<_FavoriteButton> {
  bool _bumped = false;

  void _handleTap() {
    setState(() => _bumped = true);
    widget.onTap();
    Future.delayed(Duration(milliseconds: NumberConstant.animFast), () {
      if (mounted) setState(() => _bumped = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    return GestureDetector(
      onTap: _handleTap,
      child: AnimatedScale(
        scale: !reduceMotion && _bumped ? 1.2 : 1,
        duration: Duration(milliseconds: NumberConstant.animFast),
        curve: Curves.easeOutBack,
        child: AnimatedContainer(
          duration: Duration(milliseconds: NumberConstant.animNormal),
          curve: Curves.easeOut,
          decoration: BoxDecoration(
            color: widget.isFavorite ? AppColors.accent.withValues(alpha: 0.35) : AppColors.iconCircle,
            borderRadius: .circular(16),
          ),
          padding: .all(NumberConstant.favIconPadding),
          child: SvgPicture.asset(
            AssetRes.icHeart,
            colorFilter: .mode(widget.isFavorite ? AppColors.accent : AppColors.white, .srcIn),
          ),
        ),
      ),
    );
  }
}

class _FadeSlideIn extends StatefulWidget {
  final Widget child;
  final Duration delay;

  const _FadeSlideIn({required this.child, required this.delay});

  @override
  State<_FadeSlideIn> createState() => _FadeSlideInState();
}

class _FadeSlideInState extends State<_FadeSlideIn> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fade;
  late final Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: Duration(milliseconds: NumberConstant.animNormal));
    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _slide = Tween(begin: const Offset(0, 0.06), end: Offset.zero).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Future.delayed(widget.delay, () {
        if (mounted && !MediaQuery.disableAnimationsOf(context)) {
          _controller.forward();
        } else if (mounted) {
          _controller.value = 1;
        }
      });
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fade,
      child: SlideTransition(position: _slide, child: widget.child),
    );
  }
}

class _CtaSlideIn extends StatefulWidget {
  final Widget child;

  const _CtaSlideIn({required this.child});

  @override
  State<_CtaSlideIn> createState() => _CtaSlideInState();
}

class _CtaSlideInState extends State<_CtaSlideIn> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<Offset> _slide;
  late final Animation<double> _fade;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: Duration(milliseconds: NumberConstant.animSlow));
    _slide = Tween(begin: const Offset(0, 1), end: Offset.zero).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutCubic));
    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (MediaQuery.disableAnimationsOf(context)) {
        _controller.value = 1;
      } else {
        _controller.forward();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fade,
      child: SlideTransition(position: _slide, child: widget.child),
    );
  }
}

class _PressableScale extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;

  const _PressableScale({required this.child, this.onTap});

  @override
  State<_PressableScale> createState() => _PressableScaleState();
}

class _PressableScaleState extends State<_PressableScale> {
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
        child: widget.child,
      ),
    );
  }
}
