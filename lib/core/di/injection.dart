import 'package:ewire_ecom/features/home/cubit/nav_cubit.dart';
import 'package:get_it/get_it.dart';
import 'package:http/http.dart' as http;
import '../db/local_storage.dart';
import '../repository/api_repository.dart';
import '../../features/product/data/datasource/product_remote_datasource.dart';
import '../../features/product/data/repository/product_repository_impl.dart';
import '../../features/product/domain/repository/product_repository.dart';
import '../../features/product/domain/usecases/get_products.dart';
import '../../features/product/domain/usecases/get_product_by_id.dart';
import '../../features/product/logic/product_list/product_list_cubit.dart';
import '../../features/product/logic/product_detail/product_detail_cubit.dart';
import '../../features/cart/data/datasource/cart_local_datasource.dart';
import '../../features/cart/data/repository/cart_repository_impl.dart';
import '../../features/cart/domain/repository/cart_repository.dart';
import '../../features/cart/domain/usecases/get_cart_items.dart';
import '../../features/cart/domain/usecases/add_to_cart.dart';
import '../../features/cart/domain/usecases/remove_from_cart.dart';
import '../../features/cart/domain/usecases/update_cart_quantity.dart';
import '../../features/cart/domain/usecases/clear_cart.dart';
import '../../features/cart/logic/cart_cubit.dart';
import '../../features/theme/logic/theme_cubit.dart';

final sl = GetIt.instance;

void initDependencies() {
  // ── Core ──
  sl.registerLazySingleton(() => http.Client());
  sl.registerLazySingleton(() => ApiRepository(client: sl()));
  sl.registerLazySingleton(() => LocalStorage());

  // ── Product ──
  sl.registerLazySingleton<ProductRemoteDatasource>(
    () => ProductRemoteDatasourceImpl(apiRepository: sl()),
  );
  sl.registerLazySingleton<ProductRepository>(
    () => ProductRepositoryImpl(remoteDatasource: sl()),
  );
  sl.registerLazySingleton(() => GetProducts(repository: sl()));
  sl.registerLazySingleton(() => GetProductById(repository: sl()));

  sl.registerFactory(() => ProductListCubit(getProducts: sl()));
  sl.registerFactory(() => ProductDetailCubit(getProductById: sl()));

  // ── Cart ──
  sl.registerLazySingleton<CartLocalDatasource>(
    () => CartLocalDatasourceImpl(localStorage: sl()),
  );
  sl.registerLazySingleton<CartRepository>(
    () => CartRepositoryImpl(localDatasource: sl()),
  );
  sl.registerLazySingleton(() => GetCartItems(repository: sl()));
  sl.registerLazySingleton(() => AddToCart(repository: sl()));
  sl.registerLazySingleton(() => RemoveFromCart(repository: sl()));
  sl.registerLazySingleton(() => UpdateCartQuantity(repository: sl()));
  sl.registerLazySingleton(() => ClearCart(repository: sl()));

  sl.registerLazySingleton(
    () => CartCubit(
      getCartItems: sl(),
      addToCart: sl(),
      removeFromCart: sl(),
      updateCartQuantity: sl(),
      clearCart: sl(),
    ),
  );

  // ── Theme ──
  sl.registerLazySingleton(() => ThemeCubit(localStorage: sl()));

  sl.registerLazySingleton(() => NavCubit());

}
