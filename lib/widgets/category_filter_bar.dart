import 'package:material_ui/material_ui.dart';

import '../models/heritage_site.dart';

/// Horizontal row of chips: "All" plus one chip per category.
/// [selected] is null when "All" is chosen.
class CategoryFilterBar extends StatelessWidget {
  const CategoryFilterBar({
    super.key,
    required this.selected,
    required this.onSelected,
  });

  final SiteCategory? selected;
  final ValueChanged<SiteCategory?> onSelected;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        children: [
          _chip('All', selected == null, () => onSelected(null)),
          for (final category in SiteCategory.values)
            _chip(category.label, selected == category, () => onSelected(category)),
        ],
      ),
    );
  }

  Widget _chip(String label, bool isSelected, VoidCallback onTap) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: FilterChip(
        label: Text(label),
        selected: isSelected,
        onSelected: (_) => onTap(),
      ),
    );
  }
}
