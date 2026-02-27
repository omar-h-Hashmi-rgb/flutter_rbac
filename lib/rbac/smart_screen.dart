import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'user_role.dart';
import 'ui_component_type.dart';
import 'role_provider.dart';
import 'component_access_provider.dart';
import 'ui_components.dart';
import 'app_spacing.dart';
import 'auth_service.dart';

/// The Smart Screen dynamically adjusts its layout based on the active UserRole.
class SmartScreen extends ConsumerWidget {
  const SmartScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // 1. Listen to the role state.
    final currentRole = ref.watch(roleProvider);
    // 2. Listen to the dynamically derived list of allowed components.
    final allowedComponents = ref.watch(componentAccessProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('RBAC Smart Dashboard'),
        centerTitle: true,
      ),
      body: Column(
        children: [
          // UI Control to toggle roles
          Padding(
            padding: const EdgeInsets.symmetric(vertical: AppSpacing.xl, horizontal: AppSpacing.lg),
            child: SegmentedButton<UserRole>(
              segments: const [
                ButtonSegment(value: UserRole.admin, label: Text('Admin')),
                ButtonSegment(value: UserRole.standardUser, label: Text('Standard')),
                ButtonSegment(value: UserRole.guest, label: Text('Guest')),
              ],
              selected: {currentRole},
              onSelectionChanged: (Set<UserRole> newSelection) {
                // UI only calls the service layer. It does NOT mutate state directly.
                ref.read(authServiceProvider).changeUserRole(newSelection.first);
              },
            ),
          ),
          
          Expanded(
            child: ListView(
              // Iterate over all possible component types ensuring consistent order.
              children: UIComponentType.values.map((type) {
                final isAllowed = allowedComponents.contains(type);
                
                // AnimatedSize automatically animates the appearance and disappearance 
                // of elements as their bounds change (from 0 to natural size).
                // It ensures the layout reflows naturally with zero ghosting.
                return AnimatedSize(
                  duration: const Duration(milliseconds: 350),
                  curve: Curves.easeInOutCubic,
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 250),
                    child: isAllowed
                        // Use the declarative mapper to grab the correct widget
                        ? ComponentMapper.getWidgetForType(type)
                        // By returning a 0-height SizedBox when missing, we smoothly snap the layout
                        : const SizedBox.shrink(),
                  ),
                );
              }).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
