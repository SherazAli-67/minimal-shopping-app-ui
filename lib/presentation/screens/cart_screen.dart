import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:minimal_shopping_app_ui/constants/number_constant.dart';
import 'package:minimal_shopping_app_ui/constants/string_const.dart';
import 'package:minimal_shopping_app_ui/core/app_colors.dart';
import 'package:minimal_shopping_app_ui/core/app_textstyles.dart';
import 'package:minimal_shopping_app_ui/core/asset_res.dart';
import 'package:minimal_shopping_app_ui/core/models/cart_item_model.dart';
import 'package:minimal_shopping_app_ui/presentation/providers/cart_provider.dart';
import 'package:minimal_shopping_app_ui/presentation/widgets/circle_icon_button.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (_) => CartProvider(),
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: .fromLTRB(NumberConstant.horizontalPadding, 12, NumberConstant.horizontalPadding, 0),
            child: Column(
              spacing: 16,
              children: [
                _buildAppBar(context),
                Expanded(
                  child: Consumer<CartProvider>(
                    builder: (context, provider, _) {
                      final reduceMotion = MediaQuery.disableAnimationsOf(context);
                      return SingleChildScrollView(
                        padding: .only(bottom: 16),
                        child: Column(
                          spacing: 18,
                          children: [
                            ...List.generate(provider.items.length, (index) {
                              final item = _buildCartItem(provider.items[index], index);
                              if (reduceMotion) return item;
                              return _FadeSlideIn(
                                delay: Duration(milliseconds: index * NumberConstant.animStagger),
                                child: item,
                              );
                            }),
                            reduceMotion
                                ? _buildSummary(provider)
                                : _FadeSlideIn(
                                    delay: Duration(milliseconds: provider.items.length * NumberConstant.animStagger),
                                    child: _buildSummary(provider),
                                  ),
                          ],
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ),
        bottomNavigationBar: _buildCheckoutButton(),
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    return Row(
      children: [
        CircleIconButton(iconPath: AssetRes.icBack, iconColor: AppColors.white, onTap: () => context.pop(), padding: .all(9),),
        Expanded(child: Text(StringConst.myCart, style: AppTextStyles.screenTitle, textAlign: .center,),),
        CircleIconButton(iconPath: AssetRes.icCartAdd, iconColor: AppColors.white, padding: .all(13),),
      ],
    );
  }

  Widget _buildCartItem(CartItemModel item, int index) {
    return Consumer<CartProvider>(
      builder: (context, provider, _) {
        return Container(
          decoration: BoxDecoration(
            color: AppColors.card,
            borderRadius: .circular(NumberConstant.cartCardRadius),
            border: .all(color: AppColors.borderLight),
          ),
          padding: .all(12),
          child: Row(
            spacing: 15,
            children: [
              Container(
                width: 140,
                decoration: BoxDecoration(color: AppColors.cardElevated, borderRadius: .circular(10),),
                clipBehavior: .hardEdge,
                padding: .symmetric(vertical: 8, horizontal: 12),
                child: AspectRatio(
                  aspectRatio: 140 / 100,
                  child: Image.asset(item.product.imagePath, fit: .contain,),
                ),
              ),
              Expanded(
                child: Column(
                  spacing: 12,
                  crossAxisAlignment: .start,
                  children: [
                    Column(
                      spacing: 3,
                      crossAxisAlignment: .start,
                      children: [
                        Text(item.product.name, style: AppTextStyles.cartName, maxLines: 1, overflow: .ellipsis,),
                        Text(item.product.category, style: AppTextStyles.cartCategory, maxLines: 1, overflow: .ellipsis,),
                      ],
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: AnimatedSwitcher(
                            duration: Duration(milliseconds: NumberConstant.animFast),
                            child: Text(
                              '\$${(item.product.price * item.quantity).toStringAsFixed(2)}',
                              key: ValueKey('${item.product.id}-${item.quantity}'),
                              style: AppTextStyles.cartPrice,
                            ),
                          ),
                        ),
                        _buildQuantityControl(
                          quantity: item.quantity,
                          onDecrease: () => provider.decreaseQuantity(index),
                          onIncrease: () => provider.increaseQuantity(index),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildQuantityControl({required int quantity, required VoidCallback onDecrease, required VoidCallback onIncrease}) {
    return Container(
      decoration: BoxDecoration(color: AppColors.qtyBg, borderRadius: .circular(357),),
      padding: .symmetric(horizontal: 6, vertical: 6),
      child: Row(
        spacing: 8,
        mainAxisSize: .min,
        children: [
          _PressableScale(onTap: onDecrease, child: SvgPicture.asset(AssetRes.icQtyMinus),),
          AnimatedSwitcher(
            duration: Duration(milliseconds: NumberConstant.animFast),
            transitionBuilder: (child, animation) => ScaleTransition(
              scale: animation,
              child: FadeTransition(opacity: animation, child: child),
            ),
            child: Text('$quantity', key: ValueKey(quantity), style: AppTextStyles.qty,),
          ),
          _PressableScale(onTap: onIncrease, child: SvgPicture.asset(AssetRes.icQtyPlus),),
        ],
      ),
    );
  }

  Widget _buildSummary(CartProvider provider) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.card,
        borderRadius: .circular(NumberConstant.cartCardRadius),
        border: .all(color: AppColors.borderLight),
      ),
      padding: .all(20),
      child: Column(
        spacing: 20,
        children: [
          Container(
            decoration: BoxDecoration(
              color: AppColors.promoBg,
              borderRadius: .circular(62),
              border: .all(color: AppColors.borderLight),
            ),
            padding: .symmetric(horizontal: 10, vertical: 10),
            child: Row(
              spacing: 8,
              children: [
                Expanded(
                  child: TextField(
                    onChanged: provider.updatePromoCode,
                    style: AppTextStyles.promoHint.copyWith(color: AppColors.textPrimary),
                    decoration: InputDecoration(
                      isDense: true,
                      border: .none,
                      hintText: StringConst.applyPromoCode,
                      hintStyle: AppTextStyles.promoHint,
                    ),
                  ),
                ),
                _ApplyPromoButton(applied: provider.promoApplied, onTap: provider.applyPromo,),
              ],
            ),
          ),
          _AnimatedAmountRow(label: StringConst.orderTotal, amount: provider.orderTotal,),
          _AnimatedAmountRow(label: StringConst.offer, amount: provider.offerAmount,),
          Divider(color: AppColors.borderLight, height: 1,),
          _AnimatedAmountRow(label: StringConst.total, amount: provider.total, emphasize: true,),
        ],
      ),
    );
  }

  Widget _buildCheckoutButton() {
    return SafeArea(
      top: false,
      child: Column(
        mainAxisSize: .min,
        children: [
          _CtaSlideIn(
            child: Padding(
              padding: .fromLTRB(NumberConstant.horizontalPadding, 8, NumberConstant.horizontalPadding, 16),
              child: _CheckoutButton(),
            ),
          ),
        ],
      ),
    );
  }
}

class _ApplyPromoButton extends StatefulWidget {
  final bool applied;
  final VoidCallback onTap;

  const _ApplyPromoButton({required this.applied, required this.onTap});

  @override
  State<_ApplyPromoButton> createState() => _ApplyPromoButtonState();
}

class _ApplyPromoButtonState extends State<_ApplyPromoButton> {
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
        child: AnimatedContainer(
          duration: Duration(milliseconds: NumberConstant.animNormal),
          curve: Curves.easeOut,
          decoration: BoxDecoration(
            color: widget.applied ? AppColors.accent : AppColors.applyBg,
            borderRadius: .circular(64),
            border: .all(color: widget.applied ? AppColors.accent : AppColors.borderLight),
          ),
          padding: .symmetric(horizontal: 18, vertical: 13),
          child: Text(
            StringConst.apply,
            style: widget.applied ? AppTextStyles.buttonAccent : AppTextStyles.button,
          ),
        ),
      ),
    );
  }
}

class _AnimatedAmountRow extends StatefulWidget {
  final String label;
  final double amount;
  final bool emphasize;

  const _AnimatedAmountRow({required this.label, required this.amount, this.emphasize = false});

  @override
  State<_AnimatedAmountRow> createState() => _AnimatedAmountRowState();
}

class _AnimatedAmountRowState extends State<_AnimatedAmountRow> {
  late double _previous = widget.amount;

  @override
  void didUpdateWidget(covariant _AnimatedAmountRow oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.amount != widget.amount) _previous = oldWidget.amount;
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Text(widget.label, style: AppTextStyles.summaryLabel,),),
        TweenAnimationBuilder<double>(
          tween: Tween(begin: _previous, end: widget.amount),
          key: ValueKey(widget.amount),
          duration: Duration(milliseconds: NumberConstant.animNormal),
          curve: Curves.easeOut,
          builder: (context, value, _) => Text(
            '\$${value.toStringAsFixed(0)}',
            style: AppTextStyles.summaryValue.copyWith(fontWeight: widget.emphasize ? FontWeight.w700 : FontWeight.w600),
          ),
        ),
      ],
    );
  }
}

class _CheckoutButton extends StatefulWidget {
  @override
  State<_CheckoutButton> createState() => _CheckoutButtonState();
}

class _CheckoutButtonState extends State<_CheckoutButton> {
  bool _pressed = false;
  bool _flashed = false;

  void _onTap() {
    setState(() => _flashed = true);
    Future.delayed(Duration(milliseconds: NumberConstant.animSlow), () {
      if (mounted) setState(() => _flashed = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.disableAnimationsOf(context);
    return GestureDetector(
      onTapDown: (_) => setState(() => _pressed = true),
      onTapCancel: () => setState(() => _pressed = false),
      onTapUp: (_) => setState(() => _pressed = false),
      onTap: _onTap,
      child: AnimatedScale(
        scale: _pressed && !reduceMotion ? NumberConstant.pressScale : 1,
        duration: Duration(milliseconds: NumberConstant.animFast),
        curve: Curves.easeOut,
        child: AnimatedContainer(
          duration: Duration(milliseconds: NumberConstant.animNormal),
          curve: Curves.easeOut,
          decoration: BoxDecoration(
            color: _flashed ? AppColors.white : AppColors.accent,
            borderRadius: .circular(NumberConstant.buttonRadius),
            border: .all(color: AppColors.accent),
            boxShadow: _flashed
                ? [BoxShadow(color: AppColors.accent.withValues(alpha: 0.45), blurRadius: 18)]
                : null,
          ),
          padding: .symmetric(vertical: 18),
          alignment: .center,
          child: AnimatedDefaultTextStyle(
            duration: Duration(milliseconds: NumberConstant.animNormal),
            style: AppTextStyles.buttonAccent.copyWith(color: _flashed ? AppColors.accent : AppColors.accentText),
            child: Text(StringConst.secureCheckout),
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
        if (!mounted) return;
        if (MediaQuery.disableAnimationsOf(context)) {
          _controller.value = 1;
        } else {
          _controller.forward();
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
