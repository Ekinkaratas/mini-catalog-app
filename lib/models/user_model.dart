class UserModel {
  final String name;
  final String email;
  final String password;

  const new({required this.name, required this.email, required this.password});

  // Ls'e kaydederken
  Map<String, dynamic> toJson() => {
    "name": name,
    "email": email,
    "password": password,
  };

  // Ls'ten okurken
  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
    name: json["name"],
    email: json["email"],
    password: json["password"],
  );
}
