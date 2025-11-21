class UserProfile {
  final String name;
  final String email;
  final String role; // parent/user/admin
  final String? imageUrl;

  UserProfile({
    required this.name,
    required this.email,
    required this.role,
    this.imageUrl,
  });
}

UserProfile dummyUser = UserProfile(
  name: "Izan",
  email: "izan@gmail.com",
  role: "Parent",
);
