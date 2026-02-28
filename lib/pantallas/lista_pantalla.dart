import 'package:flutter/material.dart';
import 'detalle_pantalla.dart';

class RecipeItem {
  final String name;
  final String duration;
  final String imageUrl;
  bool isFavorite;

  RecipeItem({
    required this.name,
    required this.duration,
    required this.imageUrl,
    this.isFavorite = false,
  });
}

class RecipesListScreen extends StatefulWidget {
  const RecipesListScreen({super.key});

  @override
  State<RecipesListScreen> createState() => _RecipesListScreenState();
}

class _RecipesListScreenState extends State<RecipesListScreen> {
  final TextEditingController _searchController = TextEditingController();
  String _searchQuery = '';

  final List<RecipeItem> _recipes = [
    RecipeItem(
      name: 'Apple Pie',
      duration: '1h 15',
      imageUrl: 'https://i.imgur.com/Y8pcBtl.png',
      isFavorite: false,
    ),
    RecipeItem(
      name: 'Chicken',
      duration: '35min',
      imageUrl:
          'https://png.pngtree.com/png-vector/20240911/ourmid/pngtree-raw-uncooked-chicken-legs-with-spices-and-ingredients-for-cooking-issolated-png-image_13793288.png',
      isFavorite: false,
    ),
    RecipeItem(
      name: 'Cheesecake',
      duration: '10h 45',
      imageUrl: 'https://i.imgur.com/wUyAR3T.png',
      isFavorite: false,
    ),
    RecipeItem(
      name: 'Cookies',
      duration: '1h',
      imageUrl: 'https://i.imgur.com/2tVUi0r.png',
      isFavorite: false,
    ),
    RecipeItem(
      name: 'Wings',
      duration: '1h 5',
      imageUrl: 'https://i.imgur.com/zW6Rtbx.png',
      isFavorite: false,
    ),
  ];

  bool _isGridView = false;

  // ── Filtered list ──────────────────────────────────────────────────────────
  List<RecipeItem> get _filteredRecipes {
    if (_searchQuery.isEmpty) return _recipes;
    final query = _searchQuery.toLowerCase();
    return _recipes
        .where(
          (r) =>
              r.name.toLowerCase().contains(query) ||
              r.duration.toLowerCase().contains(query),
        )
        .toList();
  }

  @override
  void initState() {
    super.initState();
    _searchController.addListener(() {
      setState(() => _searchQuery = _searchController.text);
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filteredRecipes;

    return Scaffold(
      backgroundColor: Colors.white,
      floatingActionButton: FloatingActionButton.small(
        onPressed: () {
          Navigator.pushNamedAndRemoveUntil(
            context,
            '/welcome',
            (route) => false,
          );
        },
        backgroundColor: const Color(0xFFAA00FF),
        tooltip: 'Salir',
        child: const Icon(Icons.exit_to_app, color: Colors.white),
      ),
      body: Column(
        children: [
          // ── Purple header ──────────────────────────────────────────────────
          Container(
            color: const Color(0xFFAA00FF),
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    // Left icon
                    Align(
                      alignment: Alignment.centerLeft,
                      child: GestureDetector(
                        onTap: () => Navigator.pushNamed(context, '/profile'),
                        child: const Icon(
                          Icons.account_circle_outlined,
                          color: Colors.white,
                          size: 32,
                        ),
                      ),
                    ),

                    // Centered title + arrow
                    GestureDetector(
                      onTap: () {},
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            'All (${_recipes.length})',
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(width: 2),
                          const Icon(
                            Icons.arrow_drop_down,
                            color: Colors.white,
                          ),
                        ],
                      ),
                    ),

                    // Right icons
                    Align(
                      alignment: Alignment.centerRight,
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          GestureDetector(
                            onTap: () =>
                                setState(() => _isGridView = !_isGridView),
                            child: Icon(
                              _isGridView ? Icons.view_list : Icons.grid_view,
                              color: Colors.white,
                              size: 26,
                            ),
                          ),
                          const SizedBox(width: 14),
                          const Icon(
                            Icons.refresh,
                            color: Colors.white,
                            size: 26,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          // ── Search bar ────────────────────────────────────────────────────
          Container(
            color: Colors.white,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    height: 40,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: TextField(
                      controller: _searchController,
                      decoration: const InputDecoration(
                        hintText: 'Search...',
                        hintStyle: TextStyle(
                          color: Colors.black38,
                          fontSize: 14,
                        ),
                        prefixIcon: Icon(
                          Icons.search,
                          color: Colors.black38,
                          size: 20,
                        ),
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(vertical: 10),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                const Icon(Icons.tune, color: Colors.black54, size: 24),
                const SizedBox(width: 12),
                const Icon(
                  Icons.favorite_border,
                  color: Colors.black54,
                  size: 24,
                ),
              ],
            ),
          ),
          const Divider(height: 1),

          // ── Recipe list ───────────────────────────────────────────────────
          Expanded(
            child: filtered.isEmpty
                ? Center(
                    child: Text(
                      'No recipes found for "$_searchQuery"',
                      style: const TextStyle(
                        color: Colors.black45,
                        fontSize: 14,
                      ),
                    ),
                  )
                : ListView.separated(
                    itemCount: filtered.length,
                    separatorBuilder: (_, __) => const Divider(height: 1),
                    itemBuilder: (context, index) {
                      final recipe = filtered[index];
                      return InkWell(
                        onTap: () {
                          Navigator.pushNamed(context, '/recipe-detail');
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                          child: Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: Image.network(
                                  recipe.imageUrl,
                                  width: 70,
                                  height: 70,
                                  fit: BoxFit.cover,
                                  errorBuilder: (_, __, ___) => Container(
                                    width: 70,
                                    height: 70,
                                    color: Colors.grey.shade300,
                                    child: const Icon(
                                      Icons.restaurant,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 16),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      recipe.name,
                                      style: const TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.black87,
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      recipe.duration,
                                      style: const TextStyle(
                                        fontSize: 14,
                                        color: Colors.black45,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    recipe.isFavorite = !recipe.isFavorite;
                                  });
                                },
                                child: Icon(
                                  recipe.isFavorite
                                      ? Icons.favorite
                                      : Icons.favorite_border,
                                  color: recipe.isFavorite
                                      ? Colors.red
                                      : Colors.black38,
                                  size: 26,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
