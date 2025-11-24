import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../viewmodels/user_viewmodel.dart';
import 'user_detail_page.dart';

class UserPage extends StatelessWidget {
  const UserPage({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<UserViewModel>();

    return Scaffold(
      appBar: AppBar(title: const Text('Users')),

      body: Builder(
        builder: (_) {
          // -----------------------------
          // 🔵 ESTADO LOADING
          // -----------------------------
          if (vm.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          // -----------------------------
          // 🔴 ESTADO ERROR
          // -----------------------------
          if (vm.errorMessage.isNotEmpty) {
            return Center(
              child: Text(vm.errorMessage, style: const TextStyle(color: Colors.red)),
            );
          }

          // -----------------------------
          // ⚪ LISTA VACÍA
          // -----------------------------
          if (vm.users.isEmpty) {
            return const Center(child: Text("No users found"));
          }

          // -----------------------------
          // 🟢 LISTA DE USUARIOS
          // -----------------------------
          return ListView.builder(
            itemCount: vm.users.length,
            itemBuilder: (_, index) {
              final user = vm.users[index];

              return ListTile(
                title: Text(user.name),
                subtitle: Text("${user.email} | Website: ${user.website}"),
                onTap: () async {
                  await vm.loadUserById(user.id);

                  Navigator.push(context, MaterialPageRoute(builder: (_) => const UserDetailPage()));
                },
              );
            },
          );
        },
      ),
    );
  }
}
