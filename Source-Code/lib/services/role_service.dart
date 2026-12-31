import 'package:material_ui/material_ui.dart';

import '../models/user_role.dart';

class RoleService {
  RoleService._();

  static final RoleService instance = RoleService._();

  final ValueNotifier<UserRole> role = ValueNotifier<UserRole>(UserRole.communityMember);

  void setRole(UserRole newRole) {
    role.value = newRole;
  }

  bool can(AppPermission permission) => role.value.can(permission);
}
