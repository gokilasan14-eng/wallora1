import 'package:material_ui/material_ui.dart';

import '../models/app_user.dart';

class UserService {
  UserService._();
  static final UserService instance = UserService._();

  final ValueNotifier<List<AppUser>> users = ValueNotifier<List<AppUser>>([
    const AppUser(name: 'Aarav Sharma', email: 'aarav.sharma@wallora.app', role: 'Artist', active: true),
    const AppUser(name: 'Maya Patel', email: 'maya.patel@wallora.app', role: 'Artist', active: true),
    const AppUser(name: 'Ravi Kumar', email: 'ravi.kumar@wallora.app', role: 'Community Member', active: true),
    const AppUser(name: 'Admin User', email: 'admin@wallora.app', role: 'Admin', active: true),
  ]);

  void setRole(String email, String role) {
    users.value = [
      for (final u in users.value)
        if (u.email == email) AppUser(name: u.name, email: u.email, role: role, active: u.active) else u,
    ];
  }

  void toggleActive(String email) {
    users.value = [
      for (final u in users.value)
        if (u.email == email) AppUser(name: u.name, email: u.email, role: u.role, active: !u.active) else u,
    ];
  }
}
