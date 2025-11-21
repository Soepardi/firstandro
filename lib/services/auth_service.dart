import '../models/users_model.dart';

class AuthenticatedUser {
  final String username;
  final String password;
  final UserProfile userData;

  AuthenticatedUser({
    required this.username,
    required this.password,
    required this.userData,
  });
}

final List<AuthenticatedUser> _usersDb = [
  AuthenticatedUser(
    username: 'izan_parent',
    password: 'pass123',
    userData: UserProfile(name: "Izan", email: "izan@gmail.com", role: "Parent"),
  ),
  AuthenticatedUser(
    username: 'admin_calmi',
    password: 'adminpass',
    userData: UserProfile(
      name: "Administrator",
      email: "admin@calmi.com",
      role: "Admin",
    ),
  ),
];

UserProfile? authenticateUser(String username, String password) {
  try {
    final authEntry = _usersDb.firstWhere(
      (user) => user.username == username && user.password == password,
    );

    return authEntry.userData;
  } catch (e) {
    return null;
  }
}
