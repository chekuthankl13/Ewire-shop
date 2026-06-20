import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/utils/constants.dart';
import '../../../../core/utils/utils.dart';
import '../../../theme/logic/theme_cubit.dart';
import '../../../theme/logic/theme_state.dart';
import '../../logic/product_list/product_list_cubit.dart';
import '../../logic/product_list/product_list_state.dart';
import '../widgets/product_card.dart';
import 'product_detail_page.dart';

class ProductListPage extends StatefulWidget {
  const ProductListPage({super.key});

  @override
  State<ProductListPage> createState() => _ProductListPageState();
}

class _ProductListPageState extends State<ProductListPage> {
  @override
  void initState() {
    super.initState();
    context.read<ProductListCubit>().fetchProducts();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            floating: true,
            snap: true,
            expandedHeight: 110,
            collapsedHeight: 60,
            flexibleSpace: FlexibleSpaceBar(
              titlePadding:
                  const EdgeInsets.only(left: 20, bottom: 14),
              title: Text(
                AppStrings.appName,
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontSize: 18,
                ),
              ),
              expandedTitleScale: 1.6,
            ),
            actions: [
              BlocBuilder<ThemeCubit, ThemeState>(
                builder: (context, themeState) {
                  return GestureDetector(
                    onTap: () =>
                        context.read<ThemeCubit>().toggleTheme(),
                    child: Container(
                      margin: const EdgeInsets.only(right: 16),
                      padding: const EdgeInsets.all(2),
                      width: 52,
                      height: 28,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color: themeState.isDarkMode
                            ? theme.colorScheme.primary
                            : theme.colorScheme.outline
                                .withValues(alpha: 0.4),
                      ),
                      child: AnimatedAlign(
                        duration: const Duration(milliseconds: 200),
                        curve: Curves.easeInOut,
                        alignment: themeState.isDarkMode
                            ? Alignment.centerRight
                            : Alignment.centerLeft,
                        child: Container(
                          width: 24,
                          height: 24,
                          decoration: const BoxDecoration(
                            color: Colors.white,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            themeState.isDarkMode
                                ? Icons.dark_mode_rounded
                                : Icons.light_mode_rounded,
                            size: 14,
                            color: themeState.isDarkMode
                                ? theme.colorScheme.primary
                                : const Color(0xFFFF9500),
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
          BlocBuilder<ProductListCubit, ProductListState>(
            builder: (context, state) {
              return state.when(
                initial: () =>
                    const SliverFillRemaining(child: SizedBox()),
                loading: () =>
                    SliverFillRemaining(child: loading()),
                error: (message) =>
                    SliverFillRemaining(child: _buildError(context, message)),
                loaded: (products) => SliverPadding(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
                  sliver: SliverGrid(
                    gridDelegate:
                        SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: isTab(context) ? 3 : 2,
                      childAspectRatio: 0.62,
                      crossAxisSpacing: 12,
                      mainAxisSpacing: 12,
                    ),
                    delegate: SliverChildBuilderDelegate(
                      (context, index) {
                        final product = products[index];
                        return ProductCard(
                          product: product,
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => ProductDetailPage(
                                  productId: product.id),
                            ),
                          ),
                        );
                      },
                      childCount: products.length,
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildError(BuildContext context, String message) {
    final theme = Theme.of(context);
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.wifi_off_rounded,
                size: 48, color: theme.colorScheme.outline),
            const SizedBox(height: 16),
            Text(
              AppStrings.errorOccurred,
              style: theme.textTheme.headlineSmall,
            ),
            const SizedBox(height: 8),
            Text(
              message,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: () =>
                  context.read<ProductListCubit>().fetchProducts(),
              child: const Text(AppStrings.retry),
            ),
          ],
        ),
      ),
    );
  }
}
