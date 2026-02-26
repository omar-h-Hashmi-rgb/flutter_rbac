import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'user_role.dart';
import 'role_provider.dart';

/// A mock Authentication Service that simulates an API call.
/// This proves strict separation of business logic from UI logic.
/// The UI will call this service to request a role change, and this service
/// handles the internal business logic (e.g., API requests) before updating the 
/// central state via the Notifier.
class AuthService {
  final Ref ref;

  AuthService(this.ref);

  /// Simulates changing a user role with a mock API delay.
  Future<void> changeUserRole(UserRole newRole) async {
    // Simulate network latency (500ms)
    await Future.delayed(const Duration(milliseconds: 500));
    
    // Directly mutate the Riverpod state after successful "API call"
    ref.read(roleProvider.notifier).setRole(newRole);
  }
}

/// Global provider for the AuthService
final authServiceProvider = Provider<AuthService>((ref) {
  return AuthService(ref);
});
