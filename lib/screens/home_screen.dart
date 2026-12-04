import 'package:material_ui/material_ui.dart';

import '../data/heritage_sites.dart';
import '../models/heritage_site.dart';
import '../widgets/category_filter_bar.dart';
import '../widgets/empty_state.dart';
import '../widgets/site_card.dart';
import 'detail_screen.dart';

/// HOME SCREEN: lists heritage sites, with search by name/location/category
/// and quick category filter chips.
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _searchController = TextEditingController();
  String _query = '';
  SiteCategory? _category; // null = all categories

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  /// Sites matching both the search text and the selected category.
  List<HeritageSite> get _results => heritageSites
      .where((s) => (_category == null || s.category == _category) && s.matches(_query))
      .toList();

  void _clearSearch() {
    _searchController.clear();
    setState(() => _query = '');
  }

  void _openDetail(HeritageSite site) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => DetailScreen(site: site)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final results = _results;
    final text = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Pangasinan Heritage Guide')),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
            child: SearchBar(
              controller: _searchController,
              hintText: 'Search by name, town or category',
              leading: const Icon(Icons.search),
              trailing: [
                if (_query.isNotEmpty)
                  IconButton(
                    tooltip: 'Clear search',
                    icon: const Icon(Icons.close),
                    onPressed: _clearSearch,
                  ),
              ],
              elevation: const WidgetStatePropertyAll(1),
              onChanged: (value) => setState(() => _query = value),
            ),
          ),
          CategoryFilterBar(
            selected: _category,
            onSelected: (c) => setState(() => _category = c),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
            // liveRegion: TalkBack reads the new count after each search.
            child: Semantics(
              liveRegion: true,
              child: Text(
                results.length == heritageSites.length
                    ? 'Showing all ${heritageSites.length} heritage sites'
                    : 'Showing ${results.length} of ${heritageSites.length} heritage sites',
                style: text.bodySmall,
              ),
            ),
          ),
          Expanded(
            child: results.isEmpty
                ? EmptyState(
                    icon: Icons.travel_explore,
                    title: 'No sites found',
                    message: 'Try another keyword or choose a different category.',
                    actionLabel: 'Show all sites',
                    onAction: () {
                      _clearSearch();
                      setState(() => _category = null);
                    },
                  )
                : _SiteList(sites: results, onOpen: _openDetail),
          ),
        ],
      ),
    );
  }
}

/// One column of cards on phones, two columns on tablets / landscape.
class _SiteList extends StatelessWidget {
  const _SiteList({required this.sites, required this.onOpen});

  final List<HeritageSite> sites;
  final ValueChanged<HeritageSite> onOpen;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 600 ? 2 : 1;
        if (columns == 1) {
          return ListView.separated(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
            itemCount: sites.length,
            separatorBuilder: (_, _) => const SizedBox(height: 16),
            itemBuilder: (_, i) => SiteCard(site: sites[i], onTap: () => onOpen(sites[i])),
          );
        }
        return GridView.builder(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            mainAxisSpacing: 16,
            crossAxisSpacing: 16,
            mainAxisExtent: 330,
          ),
          itemCount: sites.length,
          itemBuilder: (_, i) => SiteCard(site: sites[i], onTap: () => onOpen(sites[i])),
        );
      },
    );
  }
}
