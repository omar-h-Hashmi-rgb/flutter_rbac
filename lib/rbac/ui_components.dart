import 'package:flutter/material.dart';
import 'ui_component_type.dart';
import 'app_spacing.dart';

/// Base card for consistent visual polish across all components.
/// Note: Elevation, margin, and shape are now globally enforced via `CardTheme` in `AppTheme`.
class BaseComponentCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Widget child;

  const BaseComponentCard({
    Key? key,
    required this.title,
    required this.icon,
    required this.child,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      // Padding is applied inside the globally styled card.
      child: Padding(
        padding: const EdgeInsets.all(AppSpacing.lg),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: Theme.of(context).colorScheme.primary),
                const SizedBox(width: AppSpacing.sm),
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
              ],
            ),
            const SizedBox(height: AppSpacing.md),
            child,
          ],
        ),
      ),
    );
  }
}

// 1. Revenue Chart
class RevenueChartCard extends StatelessWidget {
  const RevenueChartCard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const BaseComponentCard(
      title: 'Revenue Chart',
      icon: Icons.show_chart,
      child: Text('Placeholder for a beautiful revenue chart.'),
    );
  }
}

// 2. User Logs
class UserLogsCard extends StatelessWidget {
  const UserLogsCard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const BaseComponentCard(
      title: 'User Logs',
      icon: Icons.list_alt,
      child: Text('Recent activity logs securely displayed here.'),
    );
  }
}

// 3. Settings
class SettingsCard extends StatelessWidget {
  const SettingsCard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const BaseComponentCard(
      title: 'Settings',
      icon: Icons.settings,
      child: Text('System properties and configuration options.'),
    );
  }
}

// 4. Profile
class ProfileCard extends StatelessWidget {
  const ProfileCard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const BaseComponentCard(
      title: 'User Profile',
      icon: Icons.person,
      child: Text('Manage your personal details and preferences.'),
    );
  }
}

// 5. Daily Tasks
class DailyTasksCard extends StatelessWidget {
  const DailyTasksCard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const BaseComponentCard(
      title: 'Daily Tasks',
      icon: Icons.check_circle_outline,
      child: Text('Your to-do list for today.'),
    );
  }
}

// 6. Help Center
class HelpCenterCard extends StatelessWidget {
  const HelpCenterCard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const BaseComponentCard(
      title: 'Help Center',
      icon: Icons.help_outline,
      child: Text('Find answers to common questions and contact support.'),
    );
  }
}

// 7. Billing
class BillingCard extends StatelessWidget {
  const BillingCard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const BaseComponentCard(
      title: 'Billing Information',
      icon: Icons.payment,
      child: Text('View your invoices and manage payment methods.'),
    );
  }
}

// 8. Team Management
class TeamManagementCard extends StatelessWidget {
  const TeamManagementCard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const BaseComponentCard(
      title: 'Team Management',
      icon: Icons.group,
      child: Text('Add, remove, or modify team members and roles.'),
    );
  }
}

// 9. Analytics
class AnalyticsCard extends StatelessWidget {
  const AnalyticsCard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const BaseComponentCard(
      title: 'Advanced Analytics',
      icon: Icons.analytics_outlined,
      child: Text('Deep dive into your application metrics and insights.'),
    );
  }
}

// 10. Dashboard
class DashboardCard extends StatelessWidget {
  const DashboardCard({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return const BaseComponentCard(
      title: 'Dashboard Overview',
      icon: Icons.dashboard,
      child: Text('A high-level overview of everything happening today.'),
    );
  }
}

/// Declarative Mapper to associate UIComponentType with actual Widget classes.
/// This prevents any nested if-else logic inside the UI rendering tree!
class ComponentMapper {
  static Widget getWidgetForType(UIComponentType type) {
    return switch (type) {
      UIComponentType.revenueChart => const RevenueChartCard(),
      UIComponentType.userLogs => const UserLogsCard(),
      UIComponentType.settings => const SettingsCard(),
      UIComponentType.profile => const ProfileCard(),
      UIComponentType.dailyTasks => const DailyTasksCard(),
      UIComponentType.helpCenter => const HelpCenterCard(),
      UIComponentType.billing => const BillingCard(),
      UIComponentType.teamManagement => const TeamManagementCard(),
      UIComponentType.analytics => const AnalyticsCard(),
      UIComponentType.dashboard => const DashboardCard(),
    };
  }
}
