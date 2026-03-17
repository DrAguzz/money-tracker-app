class TransactionModel {
  int? id;
  String type; // 'income' atau 'expense'
  double amount;
  String note;
  DateTime date;

  TransactionModel({
    this.id,
    required this.type,
    required this.amount,
    required this.note,
    required this.date,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'type': type,
      'amount': amount,
      'note': note,
      'date': date.toIso8601String(),
    };
  }

  factory TransactionModel.fromMap(Map<String, dynamic> map) {
    return TransactionModel(
      id: map['id'],
      type: map['type'],
      amount: map['amount'],
      note: map['note'],
      date: DateTime.parse(map['date']),
    );
  }
}
