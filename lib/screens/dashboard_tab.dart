import 'package:flutter/material.dart';
import 'package:enterprise_flutter_app/assets/styles.dart';

class DashboardTab extends StatelessWidget {
  const DashboardTab({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('Navigation Dashboard', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppStyles.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Headline Section
            Text(
              'Vector Analytics',
              style: theme.textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w900),
            ),
            const SizedBox(height: 4),
            Text(
              'Realtime tracking details for current exploration routes',
              style: theme.textTheme.bodyMedium,
            ),
            const SizedBox(height: 24),

            // Top Summary metric cards
            Row(
              children: [
                Expanded(
                  child: _buildMetricCard(
                    context,
                    title: 'Current Latitude',
                    value: '37.7749° N',
                    color: theme.colorScheme.primary,
                    icon: Icons.explore,
                  ),
                ),
                const SizedBox(width: AppStyles.md),
                Expanded(
                  child: _buildMetricCard(
                    context,
                    title: 'Current Longitude',
                    value: '122.4194° W',
                    color: theme.colorScheme.secondary,
                    icon: Icons.my_location,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),

            // Navigation Route list card
            Text(
              'Active Exploration Targets',
              style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            _buildTargetCard(context, 'Basecamp Horizon Alpha', 'Status: Active Explorer Tracking', '0.2 km away', Colors.green),
            _buildTargetCard(context, 'Mountain Ridge Peak Beta', 'Status: Secondary Sector Signal', '2.8 km away', Colors.orange),
            _buildTargetCard(context, 'Shoreline Coast Gamma', 'Status: Standby Connection', '12.4 km away', Colors.grey),
          ],
        ),
      ),
    );
  }

  Widget _buildMetricCard(
    BuildContext context, {
    required String title,
    required String value,
    required Color color,
    required IconData icon,
  }) {
    final theme = Theme.of(context);
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppStyles.radiusMd)),
      child: Padding(
        padding: const EdgeInsets.all(AppStyles.md),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              backgroundColor: color.withOpacity(0.1),
              child: Icon(icon, color: color),
            ),
            const SizedBox(height: 16),
            Text(title, style: theme.textTheme.bodyMedium),
            const SizedBox(height: 4),
            Text(
              value,
              style: theme.textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTargetCard(BuildContext context, String name, String status, String distance, Color color) {
    return Card(
      margin: const EdgeInsets.only(bottom: AppStyles.sm),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppStyles.radiusMd)),
      child: ListTile(
        leading: Icon(Icons.location_on, color: color),
        title: Text(name, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(status),
        trailing: Container(
          padding: const EdgeInsets.symmetric(horizontal: AppStyles.sm, vertical: 4),
          decoration: BoxDecoration(
            color: Colors.grey.withOpacity(0.1),
            borderRadius: BorderRadius.circular(AppStyles.radiusSm),
          ),
          child: Text(
            distance,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
          ),
        ),
      ),
    );
  }
}
