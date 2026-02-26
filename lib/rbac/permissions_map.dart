import 'user_role.dart';
import 'ui_component_type.dart';

/// A declarative mapping of each role to the exact list of components they are allowed to access.
/// 
/// WHY THIS IS SCALABLE & CLEAN:
/// 1. Zero Nested If-Else: We completely eliminate scattered `if (role == admin) { ... } else if (...)` checks.
/// 2. Centralized Source of Truth: All permission logic lives in this single file. 
/// 3. O(1) Lookups: To determine access, the system simply looks up the active role in this map.
/// 4. Extensibility: To add a new role or component, you merely add a key-value pair here. It automatically
///    propagates to the entire app without changing a single line of business or UI logic.
const Map<UserRole, List<UIComponentType>> rolePermissionsMap = {
  UserRole.admin: [
    UIComponentType.revenueChart,
    UIComponentType.userLogs,
    UIComponentType.settings,
    UIComponentType.profile,
    UIComponentType.dailyTasks,
    UIComponentType.helpCenter,
    UIComponentType.billing,
    UIComponentType.teamManagement,
    UIComponentType.analytics,
    UIComponentType.dashboard,
  ],
  UserRole.standardUser: [
    // Standard user has exactly 5 components, including profile, dailyTasks, and helpCenter.
    UIComponentType.profile,
    UIComponentType.dailyTasks,
    UIComponentType.helpCenter,
    UIComponentType.dashboard,
    UIComponentType.settings,
  ],
  UserRole.guest: [
    UIComponentType.helpCenter,
    UIComponentType.dashboard,
  ],
};
