import 'package:material_ui/material_ui.dart';

import '../models/heritage_site.dart';
import '../state/favorites_controller.dart';
import '../theme/app_theme.dart';
import '../widgets/category_badge.dart';
import '../widgets/favorite_button.dart';

/// DETAIL SCREEN: everything about one heritage site.
class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key, required this.site});

  final HeritageSite site;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    final favorites = FavoritesScope.of(context);
    final saved = favorites.isFavorite(site);

    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // Large photo that collapses into a normal app bar when scrolling.
          SliverAppBar(
            expandedHeight: 240,
            pinned: true,
            actions: [FavoriteButton(site: site, onDark: true), const SizedBox(width: 4)],
            flexibleSpace: FlexibleSpaceBar(
              background: Semantics(
                label: 'Illustration of ${site.name}',
                image: true,
                child: Image.asset(site.image, fit: BoxFit.cover),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 32),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CategoryBadge(category: site.category),
                  const SizedBox(height: 10),
                  Text(
                    site.name,
                    style: text.headlineSmall?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 6),
                  Row(
                    children: [
                      const Icon(Icons.place_outlined, size: 18, color: AppColors.accentText),
                      const SizedBox(width: 4),
                      Expanded(child: Text(site.location, style: text.bodyMedium)),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Text(site.description, style: text.bodyLarge?.copyWith(height: 1.5)),
                  const SizedBox(height: 24),
                  Text('Highlights', style: text.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                  const SizedBox(height: 8),
                  for (final h in site.highlights)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 6),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Icon(Icons.check_circle_outline, size: 20, color: AppColors.primary),
                          const SizedBox(width: 8),
                          Expanded(child: Text(h, style: text.bodyMedium)),
                        ],
                      ),
                    ),
                  const SizedBox(height: 16),
                  _InfoTile(icon: Icons.schedule, label: 'Best time to visit', value: site.bestTime),
                  if (site.contact != null)
                    _InfoTile(
                      icon: Icons.contact_phone_outlined,
                      label: 'Contact',
                      value: site.contact!,
                    ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: saved
                        ? OutlinedButton.icon(
                            onPressed: () => favorites.toggle(site),
                            icon: const Icon(Icons.favorite),
                            label: const Text('Saved to favorites'),
                          )
                        : FilledButton.icon(
                            onPressed: () => favorites.toggle(site),
                            icon: const Icon(Icons.favorite_border),
                            label: const Text('Save to favorites'),
                          ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// A labeled row such as "Best time to visit: November to May".
class _InfoTile extends StatelessWidget {
  const _InfoTile({required this.icon, required this.label, required this.value});

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFE3F2F8),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: AppColors.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(label, style: text.labelMedium?.copyWith(fontWeight: FontWeight.w700)),
                const SizedBox(height: 2),
                Text(value, style: text.bodyMedium),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
