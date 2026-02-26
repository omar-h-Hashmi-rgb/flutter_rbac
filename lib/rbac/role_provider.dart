import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'user_role.dart';

/// StateNotifier (using Notifier from Riverpod 2.0+) to manage the active UserRole.
/// This acts as the centralized authority for who the current active user is.
class RoleNotifier extends Notifier<UserRole> {
  @override
  UserRole build() {
    // Default to the most restrictive role (guest) as a best security practice.
    return UserRole.guest;
  }

  /// Updates the current active role in the system.
  /// When this is called, it triggers a state update, causing all descendant 
  /// providers (like componentAccessProvider) and listening UI elements to rebuild automatically.
  void setRole(UserRole newRole) {
    state = newRole;
  }
}

/// A global, typed provider for the RoleNotifier.
final roleProvider = NotifierProvider<RoleNotifier, UserRole>(() {
  return RoleNotifier();
});
