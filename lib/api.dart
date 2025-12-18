import 'package:dio/dio.dart';
import 'model/product.dart';

class Api {
  Future<List<Product>> getApiProduct() async {
    try {
      var dio = Dio();
      var response = await dio.get('https://dummyjson.com/products');

      List data = response.data["products"];

      return data.map((e) => Product.fromJson(e)).toList();
    } catch (e) {
      print("Error: $e");
      return [];
    }
  }
}

final apiTest = Api();
