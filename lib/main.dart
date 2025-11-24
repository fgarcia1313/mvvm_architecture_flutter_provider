import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'services/user_service.dart';
import 'viewmodels/user_viewmodel.dart';
import 'views/user_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        // ---------------------------
        // 1. Registrar el Service
        // ---------------------------
        Provider<UserService>(create: (_) => UserService()),

        // ---------------------------
        // 2. Registrar el ViewModel
        // ---------------------------
        ChangeNotifierProvider<UserViewModel>(
          create: (context) {
            final service = context.read<UserService>();
            return UserViewModel(service);
          },
        ),
      ],
      child: MaterialApp(debugShowCheckedModeBanner: false, title: 'MVVM + Provider Example', home: const UserPage()),
    );
  }
}
