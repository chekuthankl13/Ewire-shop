
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/utils/constants.dart';
import '../../../cart/logic/cart_cubit.dart';
import '../../../cart/logic/cart_state.dart';
import '../../../cart/presentation/pages/cart_page.dart';
import '../../../product/presentation/pages/product_list_page.dart';
import '../../cubit/nav_cubit.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final _pages = const [ProductListPage(), CartPage()];

  @override
  Widget build(BuildContext context) {
    return BlocListener<NavCubit, int>(
      listener: (context, index) => setState(() {}),
      child: Scaffold(
        extendBody: true,
        body: IndexedStack(
          index: context.watch<NavCubit>().state,
          children: _pages,
        ),
        bottomNavigationBar: btnNav(Theme.of(context)),
      ),
    );
  }

  Widget btnNav(ThemeData theme) {
    final isDark = theme.brightness == Brightness.dark;

    return BlocBuilder<CartCubit, CartState>(
      builder: (context, cartState) {
        return SafeArea(
          child: Container(
            margin: const EdgeInsets.fromLTRB(20, 0, 20, 12),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
            decoration: BoxDecoration(
              color: isDark
                  ? const Color(0xFF1C1C1E).withValues(alpha: 0.95)
                  : Colors.white.withValues(alpha: 0.95),
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: isDark ? 0.4 : 0.1),
                  blurRadius: 20,
                  offset: const Offset(0, 4),
                  spreadRadius: 0,
                ),
                BoxShadow(
                  color: Colors.black.withValues(alpha: isDark ? 0.2 : 0.04),
                  blurRadius: 6,
                  offset: const Offset(0, 1),
                ),
              ],
              border: Border.all(
                color: isDark
                    ? Colors.white.withValues(alpha: 0.08)
                    : Colors.black.withValues(alpha: 0.04),
                width: 0.5,
              ),
            ),
            child: Row(
              children: [
                _NavItem(
                  icon: Icons.storefront_outlined,
                  activeIcon: Icons.storefront,
                  label: AppStrings.products,
                  isSelected: context.read<NavCubit>().state == 0,
                  onTap: () => context.read<NavCubit>().update(0),
                  theme: theme,
                ),

                _NavItem(
                  icon: Icons.shopping_bag_outlined,
                  activeIcon: Icons.shopping_bag,
                  label: AppStrings.cart,
                  isSelected: context.read<NavCubit>().state == 1,
                  badgeCount: cartState.totalItems,
                  onTap: () => context.read<NavCubit>().update(1),
                  theme: theme,
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final IconData activeIcon;
  final String label;
  final bool isSelected;
  final int badgeCount;
  final VoidCallback onTap;
  final ThemeData theme;

  const _NavItem({
    required this.icon,
    required this.activeIcon,
    required this.label,
    required this.isSelected,
    this.badgeCount = 0,
    required this.onTap,
    required this.theme,
  });

  @override
  Widget build(BuildContext context) {
    final color = isSelected
        ? theme.colorScheme.primary
        : const Color(0xFF8E8E93);

    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          curve: Curves.easeInOut,
          padding: const EdgeInsets.symmetric(vertical: 2),
          decoration: BoxDecoration(
            // color: isSelected
            //     ? theme.colorScheme.primary.withValues(alpha: 0.1)
            //     : Colors.transparent,
          ),
          child: Column(
            spacing: 3,
            mainAxisSize: MainAxisSize.min,
            children: [
              Badge(
                isLabelVisible: badgeCount > 0,
                backgroundColor: Colors.redAccent,
                textColor: Colors.white,
                label: Text(
                  '$badgeCount',
                  style: TextStyle(
                    fontSize: isSelected ? 10 : 8,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                  ),
                ),
                child: Icon(
                  isSelected ? activeIcon : icon,
                  color: color,
                  size: isSelected ? 20 : 18,
                ),
              ),

              Text(
                label,
                style: TextStyle(
                  color: color,
                  fontSize: isSelected ? 11 : 9,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
