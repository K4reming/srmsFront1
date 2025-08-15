import 'package:flutter/material.dart';
import '../../shared/widgets/item_form_screen.dart';

class MenuQuickActions extends StatelessWidget {
  final VoidCallback? onAddItem;
  final VoidCallback? onImportMenu;
  final VoidCallback? onExportMenu;

  const MenuQuickActions({
    super.key,
    this.onAddItem,
    this.onImportMenu,
    this.onExportMenu,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // Quick action buttons
        if (onImportMenu != null)
          FloatingActionButton.small(
            onPressed: onImportMenu,
            heroTag: "import",
            backgroundColor: colorScheme.tertiary,
            foregroundColor: colorScheme.onTertiary,
            tooltip: 'Import Menu',
            child: const Icon(Icons.upload_file),
          ),

        if (onImportMenu != null) const SizedBox(height: 8),

        if (onExportMenu != null)
          FloatingActionButton.small(
            onPressed: onExportMenu,
            heroTag: "export",
            backgroundColor: colorScheme.secondary,
            foregroundColor: colorScheme.onSecondary,
            tooltip: 'Export Menu',
            child: const Icon(Icons.download),
          ),

        if (onExportMenu != null) const SizedBox(height: 8),

        // Main add button
        FloatingActionButton(
          onPressed: onAddItem,
          backgroundColor: colorScheme.primary,
          foregroundColor: colorScheme.onPrimary,
          tooltip: 'Add Menu Item',
          child: const Icon(Icons.add),
        ),
      ],
    );
  }
}

// Extension to add quick actions to the menu screen
extension MenuScreenQuickActions on State {
  void showAddItemDialog(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (context) => const ItemFormScreen(itemType: ItemType.menuItem),
      ),
    );
  }

  void showImportMenuDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Import Menu'),
        content: const Text(
          'Import menu items from:\n\n'
          '• CSV file\n'
          '• JSON file\n'
          '• Excel spreadsheet\n'
          '• Restaurant POS system\n'
          '• Online menu platforms',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text(
                    'Import functionality would be implemented here',
                  ),
                ),
              );
            },
            child: const Text('Select File'),
          ),
        ],
      ),
    );
  }

  void showExportMenuDialog(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Export Menu'),
        content: const Text(
          'Export current menu to:\n\n'
          '• PDF menu for printing\n'
          '• CSV for spreadsheet\n'
          '• JSON for backup\n'
          '• QR code for digital menu\n'
          '• Online menu platforms',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text(
                    'Export functionality would be implemented here',
                  ),
                ),
              );
            },
            child: const Text('Export'),
          ),
        ],
      ),
    );
  }
}
