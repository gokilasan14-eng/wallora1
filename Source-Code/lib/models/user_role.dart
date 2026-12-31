import 'package:material_ui/material_ui.dart';

enum UserRole { admin, artist, communityMember }

enum AppPermission {
  viewWalls,
  viewActivities,
  joinActivities,
  createPosts,
  moderateContent,
  manageWalls,
  manageActivities,
  manageUsers,
}

extension UserRoleX on UserRole {
  String get label {
    switch (this) {
      case UserRole.admin:
        return 'Admin';
      case UserRole.artist:
        return 'Artist';
      case UserRole.communityMember:
        return 'Community Member';
    }
  }

  String get description {
    switch (this) {
      case UserRole.admin:
        return 'Manages the community, walls, activities, and people.';
      case UserRole.artist:
        return 'Creates and shares artwork and participates in activities.';
      case UserRole.communityMember:
        return 'Explores walls, joins activities, and supports the community.';
    }
  }

  IconData get icon {
    switch (this) {
      case UserRole.admin:
        return Icons.admin_panel_settings_rounded;
      case UserRole.artist:
        return Icons.brush_rounded;
      case UserRole.communityMember:
        return Icons.groups_rounded;
    }
  }

  Color get color {
    switch (this) {
      case UserRole.admin:
        return const Color(0xFF7B61E8);
      case UserRole.artist:
        return const Color(0xFFE97FA8);
      case UserRole.communityMember:
        return const Color(0xFF4FA8D8);
    }
  }

  Color get tint {
    switch (this) {
      case UserRole.admin:
        return const Color(0xFFF0ECFF);
      case UserRole.artist:
        return const Color(0xFFFCE9F1);
      case UserRole.communityMember:
        return const Color(0xFFEAF7FD);
    }
  }

  List<AppPermission> get permissions {
    switch (this) {
      case UserRole.admin:
        return AppPermission.values;
      case UserRole.artist:
        return const [
          AppPermission.viewWalls,
          AppPermission.viewActivities,
          AppPermission.joinActivities,
          AppPermission.createPosts,
        ];
      case UserRole.communityMember:
        return const [
          AppPermission.viewWalls,
          AppPermission.viewActivities,
          AppPermission.joinActivities,
        ];
    }
  }

  bool can(AppPermission permission) => permissions.contains(permission);
}

extension AppPermissionX on AppPermission {
  String get label {
    switch (this) {
      case AppPermission.viewWalls:
        return 'View art walls';
      case AppPermission.viewActivities:
        return 'View activities';
      case AppPermission.joinActivities:
        return 'Join activities';
      case AppPermission.createPosts:
        return 'Create art posts';
      case AppPermission.moderateContent:
        return 'Moderate content';
      case AppPermission.manageWalls:
        return 'Manage walls';
      case AppPermission.manageActivities:
        return 'Manage activities';
      case AppPermission.manageUsers:
        return 'Manage users';
    }
  }

  String get description {
    switch (this) {
      case AppPermission.viewWalls:
        return 'Browse and view community art walls.';
      case AppPermission.viewActivities:
        return 'See upcoming and ongoing community activities.';
      case AppPermission.joinActivities:
        return 'Register for and participate in activities.';
      case AppPermission.createPosts:
        return 'Share artwork and updates on community walls.';
      case AppPermission.moderateContent:
        return 'Review and remove inappropriate content.';
      case AppPermission.manageWalls:
        return 'Add, edit, and organize community art walls.';
      case AppPermission.manageActivities:
        return 'Create and manage community events and activities.';
      case AppPermission.manageUsers:
        return 'Manage member roles and community access.';
    }
  }

  IconData get icon {
    switch (this) {
      case AppPermission.viewWalls:
        return Icons.wallpaper_rounded;
      case AppPermission.viewActivities:
        return Icons.event_note_rounded;
      case AppPermission.joinActivities:
        return Icons.how_to_reg_rounded;
      case AppPermission.createPosts:
        return Icons.add_photo_alternate_outlined;
      case AppPermission.moderateContent:
        return Icons.shield_outlined;
      case AppPermission.manageWalls:
        return Icons.dashboard_customize_outlined;
      case AppPermission.manageActivities:
        return Icons.edit_calendar_rounded;
      case AppPermission.manageUsers:
        return Icons.manage_accounts_outlined;
    }
  }
}
