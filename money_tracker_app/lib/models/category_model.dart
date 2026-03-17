class CategoryModel {
  int? id;
  String name;
  bool isExpense;

  CategoryModel({this.id, required this.name, required this.isExpense});

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'isExpense': isExpense ? 1 : 0,
    };
  }

  factory CategoryModel.fromMap(Map<String, dynamic> map) {
    return CategoryModel(
      id: map['id'],
      name: map['name'],
      isExpense: map['isExpense'] == 1,
    );
  }
}
