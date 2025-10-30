class KueModel {
  final int? idkue;
  final String name;
  final double price;

  KueModel({
    this.idkue,
    required this.name,
    required this.price,
  });

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'price': price,
    };
  }

  static KueModel fromMap(Map<String, dynamic> map) {
    return KueModel(
      idkue: map['idkue'],
      name: map['name'],
      price: map['price'],
    );
  }

}
