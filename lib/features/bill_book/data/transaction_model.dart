enum TransactionType {
  jama,
  nikasi,
}

class TransactionModel {
  final String? id;
  final String khataId;
  final double amount;
  final TransactionType type;
  final String note;
  final DateTime date;

  const TransactionModel({
    this.id,
    required this.khataId,
    required this.amount,
    required this.type,
    required this.note,
    required this.date,
  });

  factory TransactionModel.fromJson(
    Map<String, dynamic> json,
    String id,
  ) {
    return TransactionModel(
      id: id,
      khataId: json['khataId'],
      amount: (json['amount'] as num).toDouble(),
      type: json['type'] == 'jama'
          ? TransactionType.jama
          : TransactionType.nikasi,
      note: json['note'] ?? '',
      date: DateTime.parse(json['date']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "khataId": khataId,
      "amount": amount,
      "type": type == TransactionType.jama
          ? "jama"
          : "nikasi",
      "note": note,
      "date": date.toIso8601String(),
    };
  }
}