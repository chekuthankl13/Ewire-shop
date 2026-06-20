import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entity/product_entity.dart';

part 'product_list_state.freezed.dart';

@freezed
abstract class ProductListState with _$ProductListState {
  const factory ProductListState.initial() = ProductListInitial;
  const factory ProductListState.loading() = ProductListLoading;
  const factory ProductListState.loaded(List<ProductEntity> products) =
      ProductListLoaded;
  const factory ProductListState.error(String message) = ProductListError;
}
