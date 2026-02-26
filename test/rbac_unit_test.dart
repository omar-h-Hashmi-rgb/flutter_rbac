import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_rbac/rbac/user_role.dart';
import 'package:flutter_rbac/rbac/role_provider.dart';
import 'package:flutter_rbac/rbac/component_access_provider.dart';

void main() {
  group('Riverpod State & Permissions Map Tests', () {
    test('standardUser role should expose exactly 5 components', () {
      final container = ProviderContainer();
      
      // Update state to standardUser
      container.read(roleProvider.notifier).setRole(UserRole.standardUser);
      
      // Read the dynamically derived component list
      final components = container.read(componentAccessProvider);
      
      // Verify exactly 5 components map to the standardUser
      expect(components.length, 5);
      
      container.dispose();
    });

    test('admin role should expose exactly 10 components', () {
      final container = ProviderContainer();
      
      // Update state to admin
      container.read(roleProvider.notifier).setRole(UserRole.admin);
      
      // Read the dynamically derived component list
      final components = container.read(componentAccessProvider);
      
      // Verify exactly 10 components map to the admin
      expect(components.length, 10);
      
      container.dispose();
    });
  });
}
