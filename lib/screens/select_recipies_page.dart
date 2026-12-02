import 'package:flutter/material.dart';
import 'recipe_detail_page.dart';

class SelectRecipiesPage extends StatelessWidget {
  final List<String> selectedIngredients;

  const SelectRecipiesPage({super.key, required this.selectedIngredients});

  static final List<Map<String, dynamic>> _allRecipes = [
    {
      'title': 'Classic Tomato Rice',
      'description': 'A quick and hearty meal using pantry staples. Perfectly seasoned and naturally vegan.',
      'cookTime': '15 min',
      'image': 'assets/images/tomato rice.jpg',
      'ingredients': ['Rice', 'Tomatoes', 'Onions'],
    },
    {
      'title': 'Savory Chicken Stew',
      'description': 'Rich, protein-packed comfort food. Excellent for meal prep and using up root vegetables.',
      'cookTime': '40 min',
      'image': 'assets/images/chicken stew.jpg',
      'ingredients': ['Chicken', 'Potatoes', 'Onions'],
    },
    {
      'title': 'Pantry Shakshuka',
      'description': 'The ultimate brunch dish made with just eggs and tomatoes. Zesty and satisfying.',
      'cookTime': '20 min',
      'image': 'assets/images/pantry.jpg',
      'ingredients': ['Eggs', 'Tomatoes', 'Onions'],
    },
    {
      'title': 'Creamy Tomato Basil Butter Beans',
      'description': 'A creamy, comforting dish made with simple pantry ingredients. Perfect for a quick weeknight dinner.',
      'cookTime': '25 min',
      'image': 'assets/images/beans butter.jpg',
      'ingredients': ['Tomatoes', 'Beans', 'onions'],
    },
  ];

  @override
  Widget build(BuildContext context) {
    final matchedRecipes = _allRecipes.where((recipe) {
      final recipeIngredients = recipe['ingredients'] as List<String>;
      return recipeIngredients.any(
        (item) => selectedIngredients.contains(item),
      );
    }).toList();

    return Scaffold(
      backgroundColor: const Color(0xFFFFFDF5),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 24.0,
                vertical: 16.0,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFE5E7EB)),
                    ),
                    child: IconButton(
                      icon: const Icon(
                        Icons.arrow_back_ios_new,
                        color: Color(0xFF1E242B),
                        size: 18,
                      ),
                      onPressed: () => Navigator.pop(context),
                    ),
                  ),
                  const Text(
                    'Recipe Suggestions',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1E242B),
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: const Color(0xFFE5E7EB)),
                    ),
                    child: IconButton(
                      icon: const Icon(
                        Icons.tune,
                        color: Color(0xFFFF9F0A),
                        size: 20,
                      ),
                      onPressed: () {},
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 24.0,
                vertical: 8.0,
              ),
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFE2F9EC),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      '${selectedIngredients.length} INGREDIENTS MATCHED',
                      style: const TextStyle(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF28C76F),
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Container(height: 1, color: const Color(0xFFE5E7EB)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),

            Expanded(
              child: matchedRecipes.isNotEmpty
                  ? ListView.builder(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24.0,
                        vertical: 8.0,
                      ),
                      itemCount: matchedRecipes.length,
                      itemBuilder: (context, index) {
                        return _buildRecipeCard(context, matchedRecipes[index]);
                      },
                    )
                  : _buildEmptyState(context),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecipeCard(BuildContext context, Map<String, dynamic> recipe) {
    final List<String> ingredients = recipe['ingredients'];

    return Container(
      margin: const EdgeInsets.only(bottom: 24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(24),
                ),
                child: Image.network(
                  recipe['image'],
                  height: 180,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
              ),
              Positioned(
                top: 12,
                right: 12,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.9),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.access_time,
                        color: Color(0xFFFF9F0A),
                        size: 14,
                      ),
                      const SizedBox(width: 4),
                      Text(
                        recipe['cookTime'],
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFFFF9F0A),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),

          Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  recipe['title'],
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF1E242B),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  recipe['description'],
                  style: const TextStyle(
                    fontSize: 13,
                    color: Color(0xFF6A707C),
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 16),

                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: ingredients.map((ing) {
                    final isMatched = selectedIngredients.contains(ing);
                    return Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: isMatched
                            ? const Color(0xFFFFF9EE)
                            : const Color(0xFFF3F4F6),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: isMatched
                              ? const Color(0xFFFFE5B4)
                              : Colors.transparent,
                        ),
                      ),
                      child: Text(
                        ing,
                        style: TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w600,
                          color: isMatched
                              ? const Color(0xFFFF9F0A)
                              : const Color(0xFF9CA3AF),
                        ),
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(height: 20),

                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: ElevatedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => RecipeDetailPage(
                            recipe: recipe,
                          ),
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFFFFFDF5),
                      foregroundColor: const Color(0xFFFF9F0A),
                      elevation: 0,
                      side: const BorderSide(
                        color: Color(0xFFFFE5B4),
                        width: 1,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: const [
                        Text(
                          'View Recipe',
                          style: TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(width: 6),
                        Icon(Icons.arrow_forward, size: 16),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.search,
                size: 32,
                color: Color(0xFFFF9F0A),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'No recipes found?',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1E242B),
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Try adding more ingredients or adjust your filters to see more delicious results.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                color: Color(0xFF6A707C),
                height: 1.4,
              ),
            ),
            const SizedBox(height: 16),
            GestureDetector(
              onTap: () => Navigator.pop(context),
              child: const Text(
                'Back to Ingredient Selection',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF28C76F),
                  decoration: TextDecoration.underline,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}






































