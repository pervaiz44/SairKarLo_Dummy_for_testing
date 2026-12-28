import 'package:flutter/material.dart';

import '../data.dart';
import '../models.dart';
import '../theme.dart';
import '../widgets/section_header.dart';

/// Checklist tab: packing list for mountain travel with a progress bar.
/// State is kept in memory for this version.
class ChecklistScreen extends StatefulWidget {
  const ChecklistScreen({super.key});

  @override
  State<ChecklistScreen> createState() => _ChecklistScreenState();
}

class _ChecklistScreenState extends State<ChecklistScreen> {
  final Set<int> _checked = <int>{};

  @override
  Widget build(BuildContext context) {
    final int done = _checked.length;
    final int total = packingItems.length;
    final double progress = total == 0 ? 0 : done / total;

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
      children: <Widget>[
        const SectionHeader(
          title: 'Packing Checklist',
          subtitle: 'Mountain essentials for Hunza, Skardu and Naran.',
        ),
        const SizedBox(height: 16),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Row(
                  children: <Widget>[
                    Expanded(
                      child: Text(
                        done == total
                            ? 'All packed. Have a great trip!'
                            : '$done of $total items packed',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                    ),
                    TextButton.icon(
                      onPressed: _checked.isEmpty
                          ? null
                          : () => setState(_checked.clear),
                      icon: const Icon(Icons.restart_alt_rounded, size: 18),
                      label: const Text('Reset'),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(999),
                  child: LinearProgressIndicator(
                    value: progress,
                    minHeight: 10,
                    backgroundColor: AppColors.emerald.withValues(alpha: 0.14),
                    valueColor:
                        const AlwaysStoppedAnimation<Color>(AppColors.emerald),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        Card(
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: <Widget>[
              for (int i = 0; i < packingItems.length; i++) ...<Widget>[
                _ChecklistTile(
                  item: packingItems[i],
                  checked: _checked.contains(i),
                  onChanged: (bool? value) {
                    setState(() {
                      if (value ?? false) {
                        _checked.add(i);
                      } else {
                        _checked.remove(i);
                      }
                    });
                  },
                ),
                if (i != packingItems.length - 1)
                  const Divider(height: 1, indent: 16, endIndent: 16),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _ChecklistTile extends StatelessWidget {
  const _ChecklistTile({
    required this.item,
    required this.checked,
    required this.onChanged,
  });

  final PackingItem item;
  final bool checked;
  final ValueChanged<bool?> onChanged;

  @override
  Widget build(BuildContext context) {
    return CheckboxListTile(
      value: checked,
      onChanged: onChanged,
      controlAffinity: ListTileControlAffinity.leading,
      activeColor: AppColors.emerald,
      title: Text(
        item.label,
        style: TextStyle(
          fontSize: 14.5,
          fontWeight: FontWeight.w600,
          color: checked ? AppColors.muted : AppColors.ink,
          decoration: checked ? TextDecoration.lineThrough : null,
        ),
      ),
      subtitle: Text(item.category),
      secondary: Icon(
        _iconForCategory(item.category),
        color: checked ? AppColors.muted : AppColors.emerald,
      ),
    );
  }

  IconData _iconForCategory(String category) {
    switch (category) {
      case 'Documents':
        return Icons.badge_rounded;
      case 'Clothing':
        return Icons.checkroom_rounded;
      case 'Health':
        return Icons.medical_services_rounded;
      case 'Money':
        return Icons.payments_rounded;
      case 'Food':
        return Icons.fastfood_rounded;
      default:
        return Icons.backpack_rounded;
    }
  }
}
