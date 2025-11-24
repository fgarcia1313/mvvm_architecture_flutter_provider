import 'package:flutter/foundation.dart';

import '../models/user_model.dart';
import '../services/user_service.dart';

class UserViewModel extends ChangeNotifier {
  final UserService userService;

  // ---------------------------
  // 🔵 ESTADO
  // ---------------------------
  bool isLoading = false;
  String errorMessage = '';
  List<UserModel> users = [];
  UserModel? selectedUser;

  UserViewModel(this.userService) {
    loadUsers(); // equivalente a onInit() en GetX
  }

  // ---------------------------
  // 1. Obtener todos los usuarios
  // ---------------------------
  Future<void> loadUsers() async {
    try {
      isLoading = true;
      errorMessage = '';
      notifyListeners();

      final result = await userService.getAllUsers();
      users = result;
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }

  // ---------------------------
  // 2. Obtener usuario por ID
  // ---------------------------
  Future<void> loadUserById(int id) async {
    try {
      isLoading = true;
      errorMessage = '';
      notifyListeners();

      final user = await userService.getUserById(id);
      selectedUser = user;
    } catch (e) {
      errorMessage = e.toString();
    } finally {
      isLoading = false;
      notifyListeners();
    }
  }
}
