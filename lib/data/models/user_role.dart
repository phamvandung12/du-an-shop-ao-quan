/// User Role Model
enum UserRole {
  user,
  admin;

  static UserRole fromString(String? role) {
    switch (role?.toLowerCase()) {
      case 'admin':
        return UserRole.admin;
      case 'user':
      default:
        return UserRole.user;
    }
  }

  @override
  String toString() {
    switch (this) {
      case UserRole.admin:
        return 'admin';
      case UserRole.user:
        return 'user';
    }
  }

  bool get isAdmin => this == UserRole.admin;
  bool get isUser => this == UserRole.user;
}
