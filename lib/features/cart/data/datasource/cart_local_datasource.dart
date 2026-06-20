import '../../../../core/db/local_storage.dart';
import '../../../../core/utils/constants.dart';
import '../models/cart_item_model.dart';

abstract class CartLocalDatasource {
  List<CartItemModel> getCartItems();
  Future<void> saveCartItems(List<CartItemModel> items);
  Future<void> clearCart();
}

class CartLocalDatasourceImpl implements CartLocalDatasource {
  final LocalStorage localStorage;

  CartLocalDatasourceImpl({required this.localStorage});

  @override
  List<CartItemModel> getCartItems() {
    final data = localStorage.read<List<dynamic>>(StorageKeys.cartItems);
    if (data == null) return [];
    return data
        .map((e) => CartItemModel.fromJson(Map<String, dynamic>.from(e)))
        .toList();
  }

  @override
  Future<void> saveCartItems(List<CartItemModel> items) async {
    final jsonList = items.map((e) => e.toJson()).toList();
    await localStorage.write(StorageKeys.cartItems, jsonList);
  }

  @override
  Future<void> clearCart() async {
    await localStorage.remove(StorageKeys.cartItems);
  }
}
