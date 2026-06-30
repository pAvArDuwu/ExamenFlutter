import 'dart:convert';
import 'package:flutter/material.dart';
import '../model/products.dart';
import '../services/api_service.dart';

class ProductsProvider with ChangeNotifier{
  final ApiService _apiService = ApiService();
  List <Products> _products = [];
  bool _isLoading = false;

  List<Products > get products => _products;
  bool get isLoading => _isLoading;

  Future<void> fetchProducts() async {
    _isLoading = true;
    notifyListeners();
     try{


       final response = await _apiService.get('products');
       if(response.statusCode == 200){

         List<dynamic> data = json.decode(response.body);
         _products = data.map((item) => Products.fromJson(item)).toList();
       }
     }catch(e){
       debugPrint('Error en fetchProducts: $e');
     }
     _isLoading=false;
     notifyListeners();
  }
  Future <bool> createProduct(Products product) async{
    try{
      final response = await _apiService.post('products', product.toJson());
      if(response.statusCode == 201){
        await fetchProducts();
        return true;
      }
    }catch(e){
      debugPrint('Error en createProduct: $e');
    }
    return false;
  }
  Future <bool> updateProduct(Products product) async{

    try{

      final response = await _apiService.post('/products/${product.id}?_method=PUT', product.toJson());
      if(response.statusCode == 200){
        await fetchProducts();
        return true;
      }
    }catch(e){
      debugPrint('Error en updateProduct: $e');
    }
    return false;
    }
    Future <bool> deleteProduct(int id) async {
      try {
        final response = await _apiService.post(
            '/products/$id?_method=DELETE', {});
        if (response.statusCode == 200) {
          _products.removeWhere((p) => p.id == id);
          notifyListeners();
          return true;
        }
      }catch(e){
         debugPrint('Error en deleteProduct: $e');
      }
      return false;
    }

}

