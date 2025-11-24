import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../viewmodels/user_viewmodel.dart';

class UserDetailPage extends StatelessWidget {
  const UserDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    final vm = context.watch<UserViewModel>();
    final user = vm.selectedUser;

    return Scaffold(
      appBar: AppBar(title: const Text('User Detail')),

      body: Builder(
        builder: (_) {
          // -----------------------------
          // 🔵 LOADING
          // -----------------------------
          if (vm.isLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          // -----------------------------
          // 🔴 ERROR
          // -----------------------------
          if (vm.errorMessage.isNotEmpty) {
            return Center(
              child: Text(vm.errorMessage, style: const TextStyle(color: Colors.red)),
            );
          }

          // -----------------------------
          // ⚪ SIN USUARIO SELECCIONADO
          // -----------------------------
          if (user == null) {
            return const Center(child: Text("No user selected"));
          }

          // -----------------------------
          // 🟢 DETALLE DE USUARIO
          // -----------------------------
          return Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('ID: ${user.id}', style: const TextStyle(fontSize: 20)),
                const SizedBox(height: 10),

                Text('Name: ${user.name}', style: const TextStyle(fontSize: 20)),
                const SizedBox(height: 10),

                Text('Email: ${user.email}', style: const TextStyle(fontSize: 18)),
                const SizedBox(height: 10),

                Text('Website: ${user.website}', style: const TextStyle(fontSize: 18)),
              ],
            ),
          );
        },
      ),
    );
  }
}
