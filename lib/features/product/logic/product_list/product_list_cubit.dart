import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../../core/usecase/usecase.dart';
import '../../domain/usecases/get_products.dart';
import 'product_list_state.dart';

class ProductListCubit extends Cubit<ProductListState> {
  final GetProducts _getProducts;

  ProductListCubit({required GetProducts getProducts})
      : _getProducts = getProducts,
        super(const ProductListState.initial());

  Future<void> fetchProducts() async {
    emit(const ProductListState.loading());
    final result = await _getProducts(const NoParams());
    result.fold(
      (failure) => emit(ProductListState.error(failure.error)),
      (products) => emit(ProductListState.loaded(products)),
    );
  }
}
