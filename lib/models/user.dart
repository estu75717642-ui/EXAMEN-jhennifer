class User {
  final String nombre;
  final String email;
  final String foto;

  User({
    required this.nombre,
    required this.email,
    required this.foto,
  });

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      nombre: "${json['name']['first']} ${json['name']['last']}",
      email: json['email'],
      foto: json['picture']['large'],
    );
  }
}