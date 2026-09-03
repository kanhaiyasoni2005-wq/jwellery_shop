class KhataModel {
  final String? id;
  final String name;
  final String mobileno;
  final String address;
  final double initialBalance;
  final String note;
  final DateTime createdAt;
  final DateTime updatedAt;

  const KhataModel({
     this.id,
    required this.name,
    required this.mobileno,
    required this.address,
    required this.initialBalance,
    required this.note,
    required this.createdAt,
    required this.updatedAt,
  });

  factory KhataModel.fromJson(Map<String, dynamic> json , String id) {
    return KhataModel(
      id: id,
      name: json['name'],
      mobileno: json['mobileno'],
      address: json['address'],
      initialBalance: (json['initialBalance'] as num).toDouble(),
      note: json['note'] ?? '',
      createdAt: DateTime.parse(json['createdAt']),
      updatedAt: DateTime.parse(json['updatedAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
  
      "name": name,
      "mobileno": mobileno,
      "address": address,
      "initialBalance": initialBalance,
      "note": note,
      "createdAt": createdAt.toIso8601String(),
      "updatedAt": updatedAt.toIso8601String(),
    };
  }
}