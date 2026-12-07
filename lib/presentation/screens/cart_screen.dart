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
                      return SingleChildScrollView(
                        padding: .only(bottom: 16),
                        child: Column(
                          spacing: 18,
                          children: [
                            ...List.generate(provider.items.length, (index) => _buildCartItem(provider.items[index], index),),
                            _buildSummary(provider),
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
                        Expanded(child: Text('\$${item.product.price.toStringAsFixed(2)}', style: AppTextStyles.cartPrice,),),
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
          GestureDetector(onTap: onDecrease, child: SvgPicture.asset(AssetRes.icQtyMinus),),
          Text('$quantity', style: AppTextStyles.qty,),
          GestureDetector(onTap: onIncrease, child: SvgPicture.asset(AssetRes.icQtyPlus),),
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
                GestureDetector(
                  onTap: provider.applyPromo,
                  child: Container(
                    decoration: BoxDecoration(
                      color: AppColors.applyBg,
                      borderRadius: .circular(64),
                      border: .all(color: AppColors.borderLight),
                    ),
                    padding: .symmetric(horizontal: 18, vertical: 13),
                    child: Text(StringConst.apply, style: AppTextStyles.button,),
                  ),
                ),
              ],
            ),
          ),
          _buildSummaryRow(StringConst.orderTotal, '\$${provider.orderTotal.toStringAsFixed(0)}'),
          _buildSummaryRow(StringConst.offer, '\$${provider.offerAmount.toStringAsFixed(0)}'),
          Divider(color: AppColors.borderLight, height: 1,),
          _buildSummaryRow(StringConst.total, '\$${provider.total.toStringAsFixed(0)}'),
        ],
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value) {
    return Row(
      children: [
        Expanded(child: Text(label, style: AppTextStyles.summaryLabel,),),
        Text(value, style: AppTextStyles.summaryValue,),
      ],
    );
  }

  Widget _buildCheckoutButton() {
    return SafeArea(
      top: false,
      child: Column(
        mainAxisSize: .min,
        children: [
          Padding(
            padding: .fromLTRB(NumberConstant.horizontalPadding, 8, NumberConstant.horizontalPadding, 16),
            child: Container(
              decoration: BoxDecoration(
                color: AppColors.accent,
                borderRadius: .circular(NumberConstant.buttonRadius),
                border: .all(color: AppColors.accent),
              ),
              padding: .symmetric(vertical: 18),
              alignment: .center,
              child: Text(StringConst.secureCheckout, style: AppTextStyles.buttonAccent,),
            ),
          ),
        ],
      ),
    );
  }
}
