import 'package:go_router/go_router.dart';
import 'package:minimal_shopping_app_ui/presentation/screens/cart_screen.dart';
import 'package:minimal_shopping_app_ui/presentation/screens/home_screen.dart';
import 'package:minimal_shopping_app_ui/presentation/screens/product_details_screen.dart';

GoRouter router = GoRouter(
  initialLocation: NamedRoutes.home.routeName,
  routes: [
    GoRoute(path: NamedRoutes.home.routeName, builder: (ctx, state) => const HomeScreen(),),
    GoRoute(
      path: NamedRoutes.productDetails.routeName,
      builder: (ctx, state) => ProductDetailsScreen(productId: state.pathParameters['id'] ?? '1',),
    ),
    GoRoute(path: NamedRoutes.cart.routeName, builder: (ctx, state) => const CartScreen(),),
  ],
);

enum NamedRoutes {
  home('/home'),
  productDetails('/product/:id'),
  cart('/cart');

  final String routeName;
  const NamedRoutes(this.routeName);
}
