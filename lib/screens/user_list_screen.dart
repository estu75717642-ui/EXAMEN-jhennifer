import 'package:flutter/material.dart';
import '../models/user.dart';
import '../services/api_random_user.dart';

class UserListScreen extends StatefulWidget {
  const UserListScreen({super.key});

  @override
  State<UserListScreen> createState() => _UserListScreenState();
}

class _UserListScreenState extends State<UserListScreen> {
  final ApiRandomUser api = ApiRandomUser();

  List<User> usuarios = [];
  bool cargando = true;

  @override
  void initState() {
    super.initState();
    cargarUsuarios();
  }

  Future<void> cargarUsuarios() async {
    usuarios = await api.obtenerUsuarios();

    setState(() {
      cargando = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Random Users"),
      ),
      body: cargando
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              itemCount: usuarios.length,
              itemBuilder: (context, index) {
                final user = usuarios[index];

                return ListTile(
                  leading: CircleAvatar(
                    backgroundImage: NetworkImage(user.foto),
                  ),
                  title: Text(user.nombre),
                  subtitle: Text(user.email),
                );
              },
            ),
    );
  }
}