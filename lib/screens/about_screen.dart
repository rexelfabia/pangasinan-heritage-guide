import 'package:material_ui/material_ui.dart';

import '../data/heritage_sites.dart';
import '../models/heritage_site.dart';
import '../theme/app_theme.dart';
import '../widgets/category_badge.dart';

/// ABOUT SCREEN: what the app is, the categories, and credits.
class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final text = Theme.of(context).textTheme;
    return Scaffold(
      appBar: AppBar(title: const Text('About')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Image.asset('assets/images/app-logo.png', height: 96, excludeFromSemantics: true),
          const SizedBox(height: 16),
          Text(
            'Pangasinan Heritage Guide',
            textAlign: TextAlign.center,
            style: text.titleLarge?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 8),
          Text(
            'A pocket guide for tourists and locals exploring the heritage sites of '
            'Pangasinan, from the Hundred Islands of Alaminos to the churches of Manaoag '
            'and Bolinao.',
            textAlign: TextAlign.center,
            style: text.bodyMedium,
          ),
          const SizedBox(height: 24),
          Text('Categories', style: text.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          for (final c in SiteCategory.values)
            ListTile(
              contentPadding: EdgeInsets.zero,
              leading: CategoryBadge(category: c),
              title: Text(
                '${heritageSites.where((s) => s.category == c).length} sites',
                style: text.bodyMedium,
              ),
            ),
          const Divider(height: 32),
          Text('How to use', style: text.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
          const SizedBox(height: 8),
          const _Tip(icon: Icons.search, text: 'Search by site name, town or category on the Home tab.'),
          const _Tip(icon: Icons.favorite_border, text: 'Tap the heart to save a site to Favorites.'),
          const _Tip(icon: Icons.explore_outlined, text: 'Open a site to see highlights, the best time to visit and who to contact.'),
          const Divider(height: 32),
          Text(
            'Elective 4 (Special Topics in IT), Activity 3\n'
            'Developed by Rexel Fabia · Built with Flutter\n'
            'Illustrations are original artwork.',
            textAlign: TextAlign.center,
            style: text.bodySmall,
          ),
        ],
      ),
    );
  }
}

class _Tip extends StatelessWidget {
  const _Tip({required this.icon, required this.text});

  final IconData icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: AppColors.primary),
          const SizedBox(width: 10),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
}
