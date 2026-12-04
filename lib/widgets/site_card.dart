import 'package:material_ui/material_ui.dart';

import '../models/heritage_site.dart';
import '../theme/app_theme.dart';
import 'category_badge.dart';
import 'favorite_button.dart';

/// Preview of one heritage site: image, category, name, location and summary.
/// Tapping the card opens the detail screen through [onTap].
/// Used on the Home and Favorites screens.
class SiteCard extends StatelessWidget {
  const SiteCard({super.key, required this.site, required this.onTap});

  final HeritageSite site;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Card.outlined(
      clipBehavior: Clip.antiAlias,
      margin: EdgeInsets.zero,
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                AspectRatio(
                  aspectRatio: 16 / 9,
                  child: Image.asset(
                    site.image,
                    fit: BoxFit.cover,
                    // Decorative here: the name below already describes the card.
                    excludeFromSemantics: true,
                  ),
                ),
                Positioned(
                  top: 4,
                  right: 4,
                  child: FavoriteButton(site: site, onDark: true),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CategoryBadge(category: site.category),
                  const SizedBox(height: 8),
                  Text(
                    site.name,
                    style: text.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.place_outlined, size: 16, color: AppColors.accentText),
                      const SizedBox(width: 4),
                      Expanded(
                        child: Text(
                          site.location,
                          style: text.bodySmall?.copyWith(color: Colors.black87),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(
                    site.summary,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: text.bodyMedium,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
