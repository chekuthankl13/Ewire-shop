import '../../../../core/config/config.dart';
import '../../../../core/repository/api_repository.dart';
import '../models/product_model.dart';

abstract class ProductRemoteDatasource {
  Future<List<ProductModel>> getProducts();
  Future<ProductModel> getProductById(int id);
}

class ProductRemoteDatasourceImpl implements ProductRemoteDatasource {
  final ApiRepository apiRepository;

  ProductRemoteDatasourceImpl({required this.apiRepository});

  @override
  Future<List<ProductModel>> getProducts() async {
    final response = await apiRepository.get(Config.products);
    final list = response as List;
    return list.map((e) => ProductModel.fromJson(e)).toList();
  }

  @override
  Future<ProductModel> getProductById(int id) async {
    final response = await apiRepository.get('${Config.products}/$id');
    return ProductModel.fromJson(response);
  }
}
