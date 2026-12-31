class AppUser {
  const AppUser({
    required this.name,
    required this.email,
    required this.role,
    required this.active,
  });

  final String name;
  final String email;
  final String role;
  final bool active;
}
