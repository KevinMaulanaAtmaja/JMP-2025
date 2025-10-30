class UserModel {
  final int? id;
  final String name;
  final String email;
  final String phone;
  final int isAdmin;
  final String password;

  UserModel({
    this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.isAdmin,
    required this.password,
  });

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'name': name,
      'email': email,
      'phone': phone,
      'isAdmin': isAdmin,
      'password': password,
    };
  }

  static UserModel fromMap(Map<String, dynamic> map) {
    return UserModel(
      id: map['id'],
      name: map['name'],
      email: map['email'],
      phone: map['phone'],
      isAdmin: map['isAdmin'] is int
          ? map['isAdmin']
          : int.tryParse(map['isAdmin'].toString()) ?? 0,
      password: map['password'],
    );
  }

  UserModel copyWith({
    int? id,
    String? name,
    String? email,
    String? phone,
    int? isAdmin,
    String? password,
  }) {
    return UserModel(
      id: id ?? this.id,
      name: name ?? this.name,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      isAdmin: isAdmin ?? this.isAdmin,
      password: password ?? this.password,
    );
  }
}
