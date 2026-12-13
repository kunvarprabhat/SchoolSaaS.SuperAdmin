import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:school_saas_super_admin/core/school_core/school_core.dart';
import 'dashboard_screen.dart';

class AppHomeScreen extends StatefulWidget {
  final Color brandColor;

  const AppHomeScreen({super.key, required this.brandColor});

  @override
  State<AppHomeScreen> createState() => _AppHomeScreenState();
}

class _AppHomeScreenState extends State<AppHomeScreen> {
  static const List<CrudModuleConfig> _modules = [
    CrudModuleConfig(
      title: 'Schools',
      endpoint: ApiEndpoints.schools,
      icon: Icons.school_rounded,
      primaryField: 'schoolName',
      secondaryFields: ['code', 'city', 'status'],
      idField: 'id',
      createEndpoint: '/api/Schools/Create',
      updateEndpoint: '/api/Schools/Update',
      deleteEndpoint: '/api/Schools/Delete',
      formFields: [
        CrudFieldSpec(key: 'schoolName', label: 'School Name'),
        CrudFieldSpec(key: 'email', label: 'Email', type: CrudFieldType.email),
        CrudFieldSpec(key: 'phone', label: 'Phone', type: CrudFieldType.phone),
        CrudFieldSpec(key: 'city', label: 'City'),
        CrudFieldSpec(key: 'address', label: 'Address', type: CrudFieldType.multiline, required: false),
      ],
    ),
    CrudModuleConfig(
      title: 'Subscriptions',
      endpoint: ApiEndpoints.schoolSubscriptions,
      icon: Icons.receipt_long_rounded,
      primaryField: 'schoolName',
      secondaryFields: ['planName', 'status', 'endDate'],
      idField: 'id',
      createEndpoint: '/api/SchoolSubscriptions/Create',
      updateEndpoint: '/api/SchoolSubscriptions/Update',
      deleteEndpoint: '/api/SchoolSubscriptions/Delete',
      formFields: [
        CrudFieldSpec(key: 'schoolRegistrationId', label: 'School ID', type: CrudFieldType.number),
        CrudFieldSpec(key: 'planId', label: 'Plan ID', type: CrudFieldType.number),
        CrudFieldSpec(key: 'startDate', label: 'Start Date', type: CrudFieldType.date),
        CrudFieldSpec(key: 'endDate', label: 'End Date', type: CrudFieldType.date),
      ],
    ),
    CrudModuleConfig(
      title: 'Tenants',
      endpoint: ApiEndpoints.tenantStatusHistory,
      icon: Icons.domain_rounded,
      primaryField: 'schoolName',
      secondaryFields: ['status', 'changedDate'],
    ),
    CrudModuleConfig(
      title: 'Plans',
      endpoint: ApiEndpoints.saasPlans,
      icon: Icons.workspace_premium_rounded,
      primaryField: 'planName',
      secondaryFields: ['price', 'billingCycle', 'status'],
      idField: 'id',
      createEndpoint: '/api/SaaSManagement/SavePlan',
      updateEndpoint: '/api/SaaSManagement/SavePlan',
      formFields: [
        CrudFieldSpec(key: 'planName', label: 'Plan Name'),
        CrudFieldSpec(key: 'monthlyPrice', label: 'Monthly Price', type: CrudFieldType.number),
        CrudFieldSpec(key: 'yearlyPrice', label: 'Yearly Price', type: CrudFieldType.number),
        CrudFieldSpec(key: 'maxStudents', label: 'Max Students', type: CrudFieldType.number),
      ],
    ),
    CrudModuleConfig(
      title: 'Revenue',
      endpoint: ApiEndpoints.saasRevenue,
      icon: Icons.analytics_rounded,
      primaryField: 'invoiceNumber',
      secondaryFields: ['schoolName', 'totalAmount', 'status'],
    ),
    CrudModuleConfig(
      title: 'Settings',
      endpoint: ApiEndpoints.systemSettings,
      icon: Icons.tune_rounded,
      primaryField: 'key',
      secondaryFields: ['value', 'category'],
    ),
  ];

  void _openModule(int index) {
    final mod = _modules[index];
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => Scaffold(
          appBar: AppBar(title: Text(mod.title)),
          body: ApiListView.fromConfig(mod, color: widget.brandColor),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final brandColor = widget.brandColor;
    return RoleShell(
      title: 'SchoolSaaS Super Admin',
      brandColor: brandColor,
      onLogout: () => context.go('/login'),
      tabs: [
        RoleShellTab(
          label: 'Home',
          icon: Icons.dashboard_rounded,
          page: AppDashboardScreen(brandColor: brandColor, onOpenModule: _openModule),
        ),
        ..._modules.take(3).map(
              (m) => RoleShellTab(
                label: m.title,
                icon: m.icon,
                page: ApiListView.fromConfig(m, color: brandColor),
              ),
            ),
      ],
    );
  }
}
