import 'package:flutter/material.dart';
import '../models/chef_models.dart';
import '../data/chef_dummy_data.dart';
import '../widgets/recipe_card.dart';
import '../widgets/feedback_card.dart';
import '../widgets/feedback_detail_modal.dart';
import '../../shared/widgets/item_form_screen.dart';
import '../../cooks_board/screens/cooks_board_screen.dart';
import 'recipe_preview_screen.dart';

class HeadChefHomeScreen extends StatefulWidget {
  const HeadChefHomeScreen({super.key});

  @override
  State<HeadChefHomeScreen> createState() => _HeadChefHomeScreenState();
}

class _HeadChefHomeScreenState extends State<HeadChefHomeScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;
  final TextEditingController _searchController = TextEditingController();

  // Recipe filters
  RecipeFilters _recipeFilters = const RecipeFilters();

  // Feedback filters
  FeedbackFilters _feedbackFilters = const FeedbackFilters();

  List<Recipe> _filteredRecipes = [];
  List<RecipeFeedback> _filteredFeedback = [];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    _applyFilters();
  }

  @override
  void dispose() {
    _tabController.dispose();
    _searchController.dispose();
    super.dispose();
  }

  void _applyFilters() {
    setState(() {
      _filteredRecipes = ChefDummyData.getFilteredRecipes(
        _recipeFilters,
        _searchController.text,
      );
      _filteredFeedback = ChefDummyData.getFilteredFeedback(
        _feedbackFilters,
        _searchController.text,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Head Chef Dashboard'),
        backgroundColor: colorScheme.primaryContainer,
        foregroundColor: colorScheme.onPrimaryContainer,
        bottom: TabBar(
          controller: _tabController,
          labelColor: colorScheme.onPrimaryContainer,
          unselectedLabelColor: colorScheme.onPrimaryContainer.withValues(
            alpha: 0.7,
          ),
          indicatorColor: colorScheme.primary,
          tabs: const [
            Tab(text: 'Recipes', icon: Icon(Icons.restaurant_menu)),
            Tab(text: 'Feedback', icon: Icon(Icons.reviews)),
          ],
        ),
        actions: [
          IconButton(
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute<void>(
                  builder: (context) => const CooksBoardScreen(),
                ),
              );
            },
            icon: const Icon(Icons.groups),
            tooltip: 'Cooks Tasks Board',
          ),
          IconButton(
            onPressed: _showFilterSheet,
            icon: const Icon(Icons.filter_list),
            tooltip: 'Filter',
          ),
        ],
      ),
      body: Column(
        children: [
          // Search bar
          Container(
            padding: const EdgeInsets.all(16),
            color: colorScheme.surface,
            child: TextField(
              controller: _searchController,
              decoration: InputDecoration(
                hintText: 'Search recipes or feedback...',
                prefixIcon: const Icon(Icons.search),
                suffixIcon: _searchController.text.isNotEmpty
                    ? IconButton(
                        onPressed: () {
                          _searchController.clear();
                          _applyFilters();
                        },
                        icon: const Icon(Icons.clear),
                      )
                    : null,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
              ),
              onChanged: (_) => _applyFilters(),
            ),
          ),

          // Content
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [_buildRecipesTab(), _buildFeedbackTab()],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () {
          Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (context) =>
                  const ItemFormScreen(itemType: ItemType.recipe),
            ),
          );
        },
        icon: const Icon(Icons.add),
        label: const Text('New Recipe'),
      ),
    );
  }

  Widget _buildRecipesTab() {
    if (_filteredRecipes.isEmpty) {
      return _buildEmptyState(
        'No recipes found',
        'Try adjusting your search or filters',
        Icons.restaurant_menu,
      );
    }

    return Column(
      children: [
        // Statistics
        Container(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: _buildStatCard(
                  'Total Recipes',
                  ChefDummyData.recipes.length.toString(),
                  Icons.restaurant_menu,
                  Colors.blue,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildStatCard(
                  'Avg Rating',
                  ChefDummyData.getAverageRating().toStringAsFixed(1),
                  Icons.star,
                  Colors.amber,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildStatCard(
                  'Popular',
                  ChefDummyData.getPopularRecipes().length.toString(),
                  Icons.trending_up,
                  Colors.green,
                ),
              ),
            ],
          ),
        ),

        // Recipe grid
        Expanded(
          child: GridView.builder(
            padding: const EdgeInsets.all(16),
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              childAspectRatio: 0.8,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
            ),
            itemCount: _filteredRecipes.length,
            itemBuilder: (context, index) {
              final recipe = _filteredRecipes[index];
              return RecipeCard(
                recipe: recipe,
                onTap: () {
                  Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (context) => RecipePreviewScreen(recipe: recipe),
                    ),
                  );
                },
                onEdit: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('Edit ${recipe.name} (UI only)')),
                  );
                },
                onDelete: () {
                  _showDeleteConfirmation(recipe);
                },
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildFeedbackTab() {
    if (_filteredFeedback.isEmpty) {
      return _buildEmptyState(
        'No feedback found',
        'Try adjusting your search or filters',
        Icons.reviews,
      );
    }

    return Column(
      children: [
        // Statistics
        Container(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              Expanded(
                child: _buildStatCard(
                  'Total Feedback',
                  ChefDummyData.feedback.length.toString(),
                  Icons.reviews,
                  Colors.purple,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildStatCard(
                  'Avg Rating',
                  ChefDummyData.getAverageFeedbackRating().toStringAsFixed(1),
                  Icons.star,
                  Colors.amber,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _buildStatCard(
                  'Recent',
                  ChefDummyData.getRecentFeedback().length.toString(),
                  Icons.schedule,
                  Colors.orange,
                ),
              ),
            ],
          ),
        ),

        // Feedback list
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: _filteredFeedback.length,
            itemBuilder: (context, index) {
              final feedback = _filteredFeedback[index];
              return Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: FeedbackCard(
                  feedback: feedback,
                  onTap: () {
                    FeedbackDetailModal.show(context, feedback);
                  },
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildStatCard(
    String title,
    String value,
    IconData icon,
    Color color,
  ) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: colorScheme.surfaceContainer,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: color.withValues(alpha: 0.2)),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 4),
          Text(
            value,
            style: theme.textTheme.titleLarge?.copyWith(
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          Text(
            title,
            style: theme.textTheme.bodySmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(String title, String subtitle, IconData icon) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 64, color: colorScheme.onSurfaceVariant),
          const SizedBox(height: 16),
          Text(
            title,
            style: theme.textTheme.headlineSmall?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            subtitle,
            style: theme.textTheme.bodyMedium?.copyWith(
              color: colorScheme.onSurfaceVariant,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  void _showFilterSheet() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => _buildFilterSheet(),
    );
  }

  Widget _buildFilterSheet() {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final currentTab = _tabController.index;

    return DraggableScrollableSheet(
      initialChildSize: 0.6,
      minChildSize: 0.3,
      maxChildSize: 0.9,
      builder: (context, scrollController) {
        return Container(
          decoration: BoxDecoration(
            color: colorScheme.surface,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
          ),
          child: Column(
            children: [
              // Handle
              Container(
                margin: const EdgeInsets.symmetric(vertical: 8),
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: colorScheme.onSurfaceVariant.withValues(alpha: 0.4),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),

              // Header
              Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        currentTab == 0 ? 'Recipe Filters' : 'Feedback Filters',
                        style: theme.textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        setState(() {
                          if (currentTab == 0) {
                            _recipeFilters = const RecipeFilters();
                          } else {
                            _feedbackFilters = const FeedbackFilters();
                          }
                        });
                        _applyFilters();
                        Navigator.of(context).pop();
                      },
                      child: const Text('Reset'),
                    ),
                    IconButton(
                      onPressed: () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.close),
                    ),
                  ],
                ),
              ),

              // Filter content
              Expanded(
                child: SingleChildScrollView(
                  controller: scrollController,
                  padding: const EdgeInsets.all(16),
                  child: currentTab == 0
                      ? _buildRecipeFilters()
                      : _buildFeedbackFilters(),
                ),
              ),

              // Apply button
              Padding(
                padding: const EdgeInsets.all(16),
                child: SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () {
                      _applyFilters();
                      Navigator.of(context).pop();
                    },
                    child: const Text('Apply Filters'),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildRecipeFilters() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Category', style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: ['All', 'Appetizer', 'Main Course', 'Dessert', 'Beverage']
              .map(
                (category) => FilterChip(
                  label: Text(category),
                  selected:
                      _recipeFilters.category ==
                      (category == 'All' ? null : category),
                  onSelected: (selected) {
                    setState(() {
                      _recipeFilters = _recipeFilters.copyWith(
                        category: selected
                            ? (category == 'All' ? null : category)
                            : null,
                      );
                    });
                  },
                ),
              )
              .toList(),
        ),
        const SizedBox(height: 16),
        const Text('Status', style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: ['All', 'Available', 'Unavailable']
              .map(
                (status) => FilterChip(
                  label: Text(status),
                  selected:
                      _recipeFilters.available ==
                      (status == 'All' ? null : status == 'Available'),
                  onSelected: (selected) {
                    setState(() {
                      _recipeFilters = _recipeFilters.copyWith(
                        available: selected
                            ? (status == 'All' ? null : status == 'Available')
                            : null,
                      );
                    });
                  },
                ),
              )
              .toList(),
        ),
      ],
    );
  }

  Widget _buildFeedbackFilters() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Rating', style: TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        Wrap(
          spacing: 8,
          children: ['All', '5 Stars', '4+ Stars', '3+ Stars', 'Below 3']
              .map(
                (rating) => FilterChip(
                  label: Text(rating),
                  selected:
                      _feedbackFilters.minRating == _getRatingValue(rating),
                  onSelected: (selected) {
                    setState(() {
                      _feedbackFilters = _feedbackFilters.copyWith(
                        minRating: selected ? _getRatingValue(rating) : null,
                      );
                    });
                  },
                ),
              )
              .toList(),
        ),
      ],
    );
  }

  double? _getRatingValue(String rating) {
    switch (rating) {
      case '5 Stars':
        return 5.0;
      case '4+ Stars':
        return 4.0;
      case '3+ Stars':
        return 3.0;
      case 'Below 3':
        return 1.0;
      default:
        return null;
    }
  }

  void _showDeleteConfirmation(Recipe recipe) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Recipe'),
        content: Text('Are you sure you want to delete "${recipe.name}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text('${recipe.name} deleted (UI only)')),
              );
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }
}
