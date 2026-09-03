import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:jwellery_shop/features/home/data/product_model.dart';

class ProductProvider extends ChangeNotifier{
  List<ProductModel> _product = [];
  List<ProductModel> get product => _product;
  List<ProductModel> _uniqueProduct = [];
  List<ProductModel> get uniqueProduct => _uniqueProduct;
  final firestore = FirebaseFirestore.instance;
  Future<void> getProduct()async{
    final snapshot = await firestore.collection("products").get();
    _product = snapshot.docs.map((e) {
      return ProductModel.fromjson(e.data());
    }).toList();
    notifyListeners();
  }
  Future<void> addProduct( ProductModel data ) async{
    await firestore.collection("products").add(data.tojson());
   
  }
   Future<void> getUniqueProducts( String category )async{
    final snapshot = await firestore.collection("products").where("catagory", isEqualTo: category).get();
    _uniqueProduct = snapshot.docs.map((e) {
      return ProductModel.fromjson(e.data());
    }).toList();
    notifyListeners();
  }
}