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
import 'package:minimal_shopping_app_ui/core/models/category_model.dart';
import 'package:minimal_shopping_app_ui/presentation/providers/home_provider.dart';
import 'package:minimal_shopping_app_ui/presentation/widgets/circle_icon_button.dart';
import 'package:minimal_shopping_app_ui/presentation/widgets/product_card.dart';
import 'package:minimal_shopping_app_ui/presentation/widgets/section_header.dart';
import 'package:minimal_shopping_app_ui/routing/router.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => HomeProvider(),
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: .fromLTRB(NumberConstant.horizontalPadding, 16, NumberConstant.horizontalPadding, 0),
            child: Column(
              spacing: 10,
              children: [
                Column(
                  spacing: 20,
                  children: [
                    _buildSearchRow(),
                    _buildCategoryTabs(),
                    SectionHeader(title: StringConst.curatedWithLove,),
                  ],
                ),
                Expanded(child: _buildProductGrid(context),),
              ],
            ),
          ),
        ),
        bottomNavigationBar: _buildBottomNav(context),
      ),
    );
  }

  Widget _buildSearchRow() {
    return Row(
      spacing: 16,
      children: [
        Expanded(
          child: Container(
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: .circular(NumberConstant.searchBarRadius),
              border: .all(color: AppColors.border),
            ),
            padding: .symmetric(horizontal: NumberConstant.searchIconPadding, vertical: NumberConstant.searchIconPadding),
            child: Row(
              spacing: 8,
              children: [
                SvgPicture.asset(AssetRes.icSearch),
                Text(StringConst.searchHint, style: AppTextStyles.searchHint,),
              ],
            ),
          ),
        ),
        CircleIconButton(iconPath: AssetRes.icFilter, iconColor: AppColors.white, padding: .all(NumberConstant.searchIconPadding),),
      ],
    );
  }

  Widget _buildCategoryTabs() {
    return Consumer<HomeProvider>(
      builder: (context, provider, _) {
        return SizedBox(
          height: 44,
          child: ListView.separated(
            scrollDirection: .horizontal,
            itemCount: AppData.categories.length,
            separatorBuilder: (_, _) => const SizedBox(width: NumberConstant.categoryGap),
            itemBuilder: (context, index) => _buildCategoryChip(
              category: AppData.categories[index],
              isSelected: provider.selectedCategoryIndex == index,
              onTap: () => provider.selectCategory(index),
            ),
          ),
        );
      },
    );
  }

  Widget _buildCategoryChip({required CategoryModel category, required bool isSelected, required VoidCallback onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: Duration(milliseconds: NumberConstant.animNormal),
        curve: Curves.easeOut,
        decoration: BoxDecoration(
          color: isSelected ? AppColors.chipSelected : AppColors.surface,
          borderRadius: .circular(NumberConstant.chipRadius),
          border: .all(color: AppColors.border),
        ),
        padding: .symmetric(horizontal: 24, vertical: 11),
        child: Row(
          spacing: 5,
          children: [
            if (category.iconPath != null)
              AnimatedScale(
                scale: isSelected ? 1.08 : 1,
                duration: Duration(milliseconds: NumberConstant.animFast),
                curve: Curves.easeOut,
                child: SvgPicture.asset(category.iconPath!, colorFilter: .mode(isSelected ? AppColors.textPrimary : AppColors.textTertiary, .srcIn),),
              ),
            AnimatedDefaultTextStyle(
              duration: Duration(milliseconds: NumberConstant.animNormal),
              curve: Curves.easeOut,
              style: isSelected ? AppTextStyles.categorySelected : AppTextStyles.category,
              child: Text(category.name),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProductGrid(BuildContext context) {
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    return GridView.builder(
      padding: .only(bottom: 16),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: NumberConstant.gridCrossAxisCount,
        crossAxisSpacing: NumberConstant.productGridGap,
        mainAxisSpacing: NumberConstant.productGridGap,
        childAspectRatio: NumberConstant.productCardAspect,
      ),
      itemCount: AppData.products.length,
      itemBuilder: (context, index) {
        final product = AppData.products[index];
        final card = ProductCard(
          product: product,
          onTap: () => context.push(NamedRoutes.productDetails.routeName.replaceFirst(':id', product.id)),
        );
        if (reduceMotion) return card;
        return _StaggeredFadeSlide(
          delay: Duration(milliseconds: index * NumberConstant.animStagger),
          child: card,
        );
      },
    );
  }

  Widget _buildBottomNav(BuildContext context) {
    return SafeArea(
      top: false,
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: .vertical(top: .circular(NumberConstant.bottomNavRadius)),
          boxShadow: [BoxShadow(color: AppColors.white.withValues(alpha: 0.12), blurRadius: 24),],
        ),
        padding: .symmetric(horizontal: 24, vertical: 16),
        child: Row(
          mainAxisAlignment: .spaceBetween,
          children: [
            _PressableScale(
              onTap: () => context.push(NamedRoutes.cart.routeName),
              child: _buildNavCircle(icon: AssetRes.icCart,),
            ),
            _buildShopNowButton(),
            _PressableScale(child: _buildNavCircle(icon: AssetRes.icFavorite,),),
            _PressableScale(child: _buildNavCircle(icon: AssetRes.icProfile,),),
          ],
        ),
      ),
    );
  }

  Widget _buildNavCircle({required String icon}) {
    return Container(
      decoration: BoxDecoration(color: AppColors.cardElevated, shape: .circle,),
      padding: .all(NumberConstant.bottomNavIconPadding),
      child: SvgPicture.asset(icon, colorFilter: .mode(AppColors.white, .srcIn),),
    );
  }

  Widget _buildShopNowButton() {
    return TweenAnimationBuilder<double>(
      tween: Tween(begin: 0.94, end: 1),
      duration: Duration(milliseconds: NumberConstant.animSlow),
      curve: Curves.easeOutBack,
      builder: (context, scale, child) => Transform.scale(scale: scale, child: child),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.cardElevated,
          borderRadius: .circular(NumberConstant.searchBarRadius),
          boxShadow: [BoxShadow(color: AppColors.accent.withValues(alpha: 0.25), blurRadius: 12),],
        ),
        child: Row(
          children: [
            Container(
              decoration: BoxDecoration(color: AppColors.accent, shape: .circle,),
              padding: .all(NumberConstant.bottomNavIconPadding),
              child: SvgPicture.asset(AssetRes.icShopBag, colorFilter: .mode(AppColors.white, .srcIn),),
            ),
            Padding(
              padding: .only(left: 6, right: 16),
              child: Text(StringConst.shopNow, style: AppTextStyles.navLabel,),
            ),
          ],
        ),
      ),
    );
  }
}

class _StaggeredFadeSlide extends StatefulWidget {
  final Widget child;
  final Duration delay;

  const _StaggeredFadeSlide({required this.child, required this.delay});

  @override
  State<_StaggeredFadeSlide> createState() => _StaggeredFadeSlideState();
}

class _StaggeredFadeSlideState extends State<_StaggeredFadeSlide> with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fade;
  late final Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(vsync: this, duration: Duration(milliseconds: NumberConstant.animNormal));
    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _slide = Tween(begin: const Offset(0, 0.08), end: Offset.zero).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));
    Future.delayed(widget.delay, () {
      if (mounted) _controller.forward();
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
