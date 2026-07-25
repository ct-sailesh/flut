import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:enterprise_flutter_app/assets/styles.dart';
import 'package:enterprise_flutter_app/stores/theme_store.dart';

class SettingsTab extends StatefulWidget {
  const SettingsTab({super.key});

  @override
  State<SettingsTab> createState() => _SettingsTabState();
}

class _SettingsTabState extends State<SettingsTab> {
  bool _mockNotifications = true;
  bool _mockLocationSync = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final themeCubit = context.watch<ThemeCubit>();
    final isDarkMode = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        title: const Text('Configuration', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(AppStyles.md),
        children: [
          // Section Title
          Text(
            'Visual Settings',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: theme.colorScheme.primary,
              letterSpacing: 1.0,
            ),
          ),
          const SizedBox(height: 8),
          
          Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppStyles.radiusMd)),
            child: Column(
              children: [
                SwitchListTile(
                  title: const Text('Dark Interface Theme'),
                  subtitle: const Text('Render app styles in deep dark colors'),
                  value: isDarkMode,
                  onChanged: (val) {
                    themeCubit.toggleTheme(val);
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // Section Title
          Text(
            'Sync Settings',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: theme.colorScheme.primary,
              letterSpacing: 1.0,
            ),
          ),
          const SizedBox(height: 8),
          
          Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppStyles.radiusMd)),
            child: Column(
              children: [
                SwitchListTile(
                  title: const Text('Push Alerts'),
                  subtitle: const Text('Receive vector track updates'),
                  value: _mockNotifications,
                  onChanged: (val) {
                    setState(() {
                      _mockNotifications = val;
                    });
                  },
                ),
                const Divider(height: 1),
                SwitchListTile(
                  title: const Text('Background Location Sync'),
                  subtitle: const Text('Update coordinates when app is closed'),
                  value: _mockLocationSync,
                  onChanged: (val) {
                    setState(() {
                      _mockLocationSync = val;
                    });
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),

          // System Metadata
          Text(
            'Device & System',
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.bold,
              color: theme.colorScheme.primary,
              letterSpacing: 1.0,
            ),
          ),
          const SizedBox(height: 8),
          
          Card(
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(AppStyles.radiusMd)),
            child: Padding(
              padding: const EdgeInsets.all(AppStyles.md),
              child: Column(
                children: [
                  _buildMetaRow('System Version', '1.0.0 (Release)'),
                  const Divider(height: 16),
                  _buildMetaRow('Network Protocol', 'HTTPS / WSS Secure'),
                  const Divider(height: 16),
                  _buildMetaRow('Database Engine', 'Hive Encrypted Box'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMetaRow(String key, String val) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(key, style: const TextStyle(fontWeight: FontWeight.w500)),
        Text(val, style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.bold)),
      ],
    );
  }
}
