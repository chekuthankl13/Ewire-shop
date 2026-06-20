import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/get_product_by_id.dart';
import 'product_detail_state.dart';

class ProductDetailCubit extends Cubit<ProductDetailState> {
  final GetProductById _getProductById;

  ProductDetailCubit({required this._getProductById})
      : super(const ProductDetailState.initial());

  Future<void> fetchProduct(int id) async {
    emit(const ProductDetailState.loading());
    final result = await _getProductById(id);
    result.fold(
      (failure) => emit(ProductDetailState.error(failure.error)),
      (product) => emit(ProductDetailState.loaded(product)),
    );
  }
}
