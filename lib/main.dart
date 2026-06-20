import 'package:ewire_ecom/features/home/cubit/nav_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_storage/get_storage.dart';
import 'core/di/injection.dart';
import 'core/routes/app_routes.dart';
import 'core/theme/app_theme.dart';
import 'core/utils/constants.dart';
import 'features/cart/logic/cart_cubit.dart';
import 'features/product/logic/product_list/product_list_cubit.dart';
import 'features/theme/logic/theme_cubit.dart';
import 'features/theme/logic/theme_state.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await GetStorage.init();
  initDependencies();

  sl<ThemeCubit>().loadTheme();
  sl<CartCubit>().loadCart();

  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: sl<ThemeCubit>()),
        BlocProvider.value(value: sl<CartCubit>()),
        BlocProvider(create: (_) => sl<ProductListCubit>()),
        BlocProvider(create: (_) => sl<NavCubit>()),

      ],
      child: BlocBuilder<ThemeCubit, ThemeState>(
        builder: (context, themeState) {
          return MaterialApp(
            title: AppStrings.appName,
            debugShowCheckedModeBanner: false,
            theme: AppTheme.light,
            darkTheme: AppTheme.dark,
            themeMode:
                themeState.isDarkMode ? ThemeMode.dark : ThemeMode.light,
            onGenerateRoute: AppRoutes.onGenerateRoute,
            initialRoute: AppRoutes.home,
          );
        },
      ),
    );
  }
}
