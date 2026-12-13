import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:school_saas_super_admin/core/school_core/school_core.dart';

class AppDashboardScreen extends ConsumerWidget {
  final Color brandColor;
  final void Function(int moduleIndex) onOpenModule;

  const AppDashboardScreen({
    super.key,
    required this.brandColor,
    required this.onOpenModule,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final session = ref.watch(authProvider).session;
    final name = session?.fullName ?? 'User';

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [brandColor, brandColor.withValues(alpha: 0.78)],
            ),
            borderRadius: BorderRadius.circular(18),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Welcome, $name',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 20,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Multi-tenant schools, plans, revenue & platform control',
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.9),
                  fontSize: 13,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 1.32,
          children: [
          KpiCard(label: 'Schools', value: 'Live', icon: Icons.school_rounded, color: brandColor, subtitle: 'All Tenants'),
          KpiCard(label: 'Subscriptions', value: 'Active', icon: Icons.subscriptions_rounded, color: brandColor, subtitle: 'Billing'),
          KpiCard(label: 'Revenue', value: 'Analytics', icon: Icons.trending_up_rounded, color: brandColor, subtitle: 'MRR / ARR'),
          KpiCard(label: 'System', value: 'Healthy', icon: Icons.monitor_heart_rounded, color: brandColor, subtitle: 'Platform'),
          ],
        ),
        const SizedBox(height: 20),
        Text(
          'Modules',
          style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 8),
        ModuleTile(title: 'Schools', subtitle: 'All schools management', icon: Icons.school_rounded, color: brandColor, onTap: () => onOpenModule(0)),
        ModuleTile(title: 'Subscriptions', subtitle: 'Subscription & billing', icon: Icons.receipt_long_rounded, color: brandColor, onTap: () => onOpenModule(1)),
        ModuleTile(title: 'Tenants', subtitle: 'Tenant status history', icon: Icons.domain_rounded, color: brandColor, onTap: () => onOpenModule(2)),
        ModuleTile(title: 'Plans', subtitle: 'Plans & pricing', icon: Icons.workspace_premium_rounded, color: brandColor, onTap: () => onOpenModule(3)),
        ModuleTile(title: 'Revenue', subtitle: 'Revenue analytics', icon: Icons.analytics_rounded, color: brandColor, onTap: () => onOpenModule(4)),
        ModuleTile(title: 'Settings', subtitle: 'System configuration', icon: Icons.tune_rounded, color: brandColor, onTap: () => onOpenModule(5)),
      ],
    );
  }
}
