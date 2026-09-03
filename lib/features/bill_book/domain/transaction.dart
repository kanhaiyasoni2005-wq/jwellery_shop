import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:jwellery_shop/features/bill_book/data/transaction_model.dart';

class TransactionProvider extends ChangeNotifier {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  List<TransactionModel> _transactions = [];

  List<TransactionModel> get data => _transactions;

  // Add Transaction
  Future<void> addTransaction(TransactionModel transaction) async {
    await _firestore
        .collection("transactions")
        .add(transaction.toJson());

    await getTransactions(transaction.khataId);
  }

  // Get Transactions
 Future<void> getTransactions(String khataId) async {
  final snapshot = await _firestore
      .collection("transactions")
      .where("khataId", isEqualTo: khataId)
      .get();

  _transactions = snapshot.docs.map((doc) {
    return TransactionModel.fromJson(
      doc.data(),
      doc.id,
    );
  }).toList();

  notifyListeners();
}
}