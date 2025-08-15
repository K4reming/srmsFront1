import 'package:flutter/material.dart';
import 'ui_previews/menu_preview_screen.dart';
import 'ui_previews/kitchen_supervisor_preview_screen.dart';
import 'ui_previews/head_chef_preview_screen.dart';
import 'ui_previews/general_manager_preview_screen.dart';
import 'data_entry_forms/menu_form_screen.dart';
import 'data_entry_forms/kitchen_supervisor_form_screen.dart';
import 'data_entry_forms/head_chef_form_screen.dart';
import 'data_entry_forms/general_manager_form_screen.dart';

class ComingSoonScreen extends StatelessWidget {
  final String moduleName;

  const ComingSoonScreen({super.key, required this.moduleName});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    final moduleConfig = _getModuleConfig(moduleName);

    return Scaffold(
      appBar: AppBar(
        title: Text('$moduleName — Coming Soon'),
        backgroundColor: colorScheme.primaryContainer,
        foregroundColor: colorScheme.onPrimaryContainer,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            // Header section
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(32),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    colorScheme.primaryContainer,
                    colorScheme.primaryContainer.withValues(alpha: 0.7),
                  ],
                ),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  Icon(moduleConfig.icon, size: 80, color: colorScheme.primary),
                  const SizedBox(height: 16),
                  Text(
                    moduleName,
                    style: theme.textTheme.headlineMedium?.copyWith(
                      color: colorScheme.primary,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Coming Soon',
                    style: theme.textTheme.titleLarge?.copyWith(
                      color: colorScheme.onPrimaryContainer,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // Description
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: colorScheme.surfaceContainerLow,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: colorScheme.outline.withValues(alpha: 0.2),
                ),
              ),
              child: Column(
                children: [
                  Icon(
                    Icons.construction,
                    color: colorScheme.onSurfaceVariant,
                    size: 48,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Design in progress',
                    style: theme.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'You can open a UI preview or a data entry form stub now (no backend).',
                    style: theme.textTheme.bodyLarge?.copyWith(
                      color: colorScheme.onSurfaceVariant,
                    ),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),

            const SizedBox(height: 32),

            // Action buttons
            Column(
              children: [
                // UI Preview button
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () => _openUIPreview(context),
                    icon: const Icon(Icons.visibility, size: 24),
                    label: const Text('Open UI Preview'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: colorScheme.primary,
                      foregroundColor: colorScheme.onPrimary,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),

                const SizedBox(height: 16),

                // Data Entry Form button
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () => _openDataEntryForm(context),
                    icon: const Icon(Icons.edit_document, size: 24),
                    label: const Text('Open Data Entry Form'),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: colorScheme.primary,
                      side: BorderSide(color: colorScheme.primary),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // Feature preview chips
            Wrap(
              spacing: 8,
              runSpacing: 8,
              alignment: WrapAlignment.center,
              children: moduleConfig.features
                  .map(
                    (feature) => Chip(
                      label: Text(feature),
                      backgroundColor: colorScheme.secondaryContainer,
                      labelStyle: TextStyle(
                        color: colorScheme.onSecondaryContainer,
                        fontSize: 12,
                      ),
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }

  _ModuleConfig _getModuleConfig(String moduleName) {
    switch (moduleName) {
      case 'Menu':
        return _ModuleConfig(
          icon: Icons.restaurant_menu,
          features: ['Categories', 'Dish Management', 'Pricing', 'Allergens'],
        );
      case 'Kitchen Section Supervisor':
        return _ModuleConfig(
          icon: Icons.assignment_ind,
          features: [
            'Staff Assignment',
            'Section Management',
            'Task Tracking',
            'Performance',
          ],
        );
      case 'Head Chef':
        return _ModuleConfig(
          icon: Icons.lunch_dining,
          features: [
            'Recipe Management',
            'Inventory Planning',
            'Quality Control',
            'Staff Coordination',
          ],
        );
      case 'General Manager':
        return _ModuleConfig(
          icon: Icons.analytics,
          features: [
            'KPI Dashboard',
            'Financial Reports',
            'Staff Management',
            'Operations Overview',
          ],
        );
      default:
        return _ModuleConfig(
          icon: Icons.help_outline,
          features: ['Coming Soon'],
        );
    }
  }

  void _openUIPreview(BuildContext context) {
    Widget previewScreen;

    switch (moduleName) {
      case 'Menu':
        previewScreen = const MenuPreviewScreen();
        break;
      case 'Kitchen Section Supervisor':
        previewScreen = const KitchenSupervisorPreviewScreen();
        break;
      case 'Head Chef':
        previewScreen = const HeadChefPreviewScreen();
        break;
      case 'General Manager':
        previewScreen = const GeneralManagerPreviewScreen();
        break;
      default:
        return;
    }

    Navigator.push(
      context,
      MaterialPageRoute<void>(builder: (context) => previewScreen),
    );
  }

  void _openDataEntryForm(BuildContext context) {
    Widget formScreen;

    switch (moduleName) {
      case 'Menu':
        formScreen = const MenuFormScreen();
        break;
      case 'Kitchen Section Supervisor':
        formScreen = const KitchenSupervisorFormScreen();
        break;
      case 'Head Chef':
        formScreen = const HeadChefFormScreen();
        break;
      case 'General Manager':
        formScreen = const GeneralManagerFormScreen();
        break;
      default:
        return;
    }

    Navigator.push(
      context,
      MaterialPageRoute<void>(builder: (context) => formScreen),
    );
  }
}

class _ModuleConfig {
  final IconData icon;
  final List<String> features;

  const _ModuleConfig({required this.icon, required this.features});
}
