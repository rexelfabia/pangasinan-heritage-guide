import 'package:material_ui/material_ui.dart';

import '../models/heritage_site.dart';
import '../theme/app_theme.dart';

/// Small colored label showing a site's category, e.g. "Natural".
/// Icon + text, so the category is never shown by color alone.
class CategoryBadge extends StatelessWidget {
  const CategoryBadge({super.key, required this.category});

  final SiteCategory category;

  @override
  Widget build(BuildContext context) {
    final color = AppColors.categoryText[category]!;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: AppColors.categoryBackground[category],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(categoryIcons[category], size: 14, color: color),
          const SizedBox(width: 4),
          Text(
            category.label,
            style: TextStyle(
              color: color,
              fontSize: 12,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.3,
            ),
          ),
        ],
      ),
    );
  }
}
