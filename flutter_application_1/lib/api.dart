import 'package:dio/dio.dart';
import 'package:flutter_application_1/model/product.dart';

class Api {
  Future<List<Product>> getAllProduct() async {
    var dio = Dio();
    String url = "https://fakestoreapi.com/products";
    List<Product> lsProduct = [];
    var response = await dio.request(url);
    if(response.statusCode == 200){
      List ls = response.data;
      lsProduct = ls.map((json) => Product.fromJson(json)).toList();
    }else{
      print("Loi roi anh oi");
    }
    return lsProduct;
  }
}
var test_api = Api();