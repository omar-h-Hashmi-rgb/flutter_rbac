import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'ui_component_type.dart';
import 'permissions_map.dart';
import 'role_provider.dart';

/// A robust provider that maps the CURRENT state of [roleProvider] into a precise list 
/// of accessible UI components.
/// 
/// SCALABILITY:
/// The entire access control pipeline is strictly functional and reactive. This provider
/// watches the active role. Whenever the role changes, it instantly derives a new list
/// of permitted components by querying [rolePermissionsMap] declaratively. 
/// 
/// The UI then simply listens to THIS provider to check: "Does this component list contain X?".
/// As a result, the UI doesn't even need to know what a "UserRole" is. It only cares about 
/// what it's allowed to draw.
final componentAccessProvider = Provider<List<UIComponentType>>((ref) {
  // 1. Reactive read of the current role.
  final currentRole = ref.watch(roleProvider);
  
  // 2. Pure declarative lookup using the static permission map. 
  // We use the null-aware operator to safely default to an empty list 
  // to prevent runtime crashes if a role happens to be missing from the map.
  return rolePermissionsMap[currentRole] ?? [];
});
