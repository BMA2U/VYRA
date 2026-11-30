import 'package:flutter/material.dart';

import 'package:vyra/app/theme/app_colors.dart';
import 'package:vyra/core/extensions/l10n_extension.dart';

/// Main dashboard screen displaying quick business overview and module entry points
class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          l10n.appTitle,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text(
              l10n.dashboardWelcome,
              style: const TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              l10n.dashboardSubtitle,
              style: const TextStyle(
                fontSize: 15,
                color: AppColors.textSecondary,
              ),
            ),
            const SizedBox(height: 24),
            _DashboardCard(
              title: l10n.dashboardProductsTitle,
              subtitle: l10n.dashboardProductsSubtitle,
              icon: Icons.inventory_2_outlined,
            ),
            _DashboardCard(
              title: l10n.dashboardInventoryTitle,
              subtitle: l10n.dashboardInventorySubtitle,
              icon: Icons.warehouse_outlined,
            ),
            _DashboardCard(
              title: l10n.dashboardSalesTitle,
              subtitle: l10n.dashboardSalesSubtitle,
              icon: Icons.point_of_sale_outlined,
            ),
          ],
        ),
      ),
    );
  }
}

class _DashboardCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;

  const _DashboardCard({
    required this.title,
    required this.subtitle,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        contentPadding: const EdgeInsets.all(16),
        leading: Icon(
          icon,
          size: 32,
          color: Theme.of(context).colorScheme.primary,
        ),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      ),
    );
  }
}
