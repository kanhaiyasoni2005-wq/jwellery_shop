import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:jwellery_shop/features/bill_book/data/khata_model.dart';

class KhataProvider extends ChangeNotifier{
  List<KhataModel> _khata = [];
  List<KhataModel> get khata => _khata;
  final firestore = FirebaseFirestore.instance;
  Future<void> getkhata()async{
    final snapshot = await firestore.collection("khata").get();
    _khata = snapshot.docs.map((data){
      return KhataModel.fromJson(data.data(), data.id);
    }).toList();
    notifyListeners();
  }
  Future<void> addkhata(KhataModel data)async{
    await firestore.collection("khata").add(data.toJson());
    notifyListeners();
  }
}