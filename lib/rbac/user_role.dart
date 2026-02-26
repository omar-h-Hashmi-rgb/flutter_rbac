/// Defines the available user roles in the system.
/// This enum makes the architecture scalable; adding a new role (e.g., 'manager' or 'auditor') 
/// is as simple as adding a new value here and defining its permissions in the permissions map, 
/// without touching any conditional logic in the UI.
enum UserRole {
  admin,
  standardUser,
  guest,
}
