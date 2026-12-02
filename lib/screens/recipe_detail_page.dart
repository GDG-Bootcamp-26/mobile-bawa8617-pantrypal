// lib/recipe_detail_page.dart

import 'package:flutter/material.dart';

class RecipeDetailPage extends StatefulWidget {
  final Map<String, dynamic> recipe;

  const RecipeDetailPage({super.key, required this.recipe});

  @override
  State<RecipeDetailPage> createState() => _RecipeDetailPageState();

  static final List<Map<String, dynamic>> _allRecipes = [
    {
      'title': 'Classic Tomato Rice',
      'description': 'A quick and hearty meal using pantry staples. Perfectly seasoned and naturally vegan.', // Unique description 1
      'cookTime': '15 min',
      'serves': '2 Pers',
      'calories': '320 kcal',
      'badge': 'PANTRY FAVORITE',
      'rating': '4.8 (124 reviews)',
      'image': 'assets/images/tomato rice.jpg',
      'ingredients': ['Rice', 'Tomatoes', 'Onions'],
      'detailedIngredients': [
        {'name': '1 cup Basmati Rice', 'missing': false},
        {'name': '3 Large Tomatoes, pureed', 'missing': false},
        {'name': '1 Onion, finely chopped', 'missing': false},
        {'name': '1 tsp Chili Powder & Salt', 'missing': true},
      ],
      'detailedInstructions': [
        {
          'title': 'Prepare the Rice',
          'desc': 'Rinse the basmati rice under cold water until the water runs clear. Soak for 15 minutes then drain completely.',
        },
        {
          'title': 'Sauté Aromatics',
          'desc': 'Heat oil in a heavy-bottomed pot. Add chopped onions and sauté until translucent and slightly golden brown.',
        },
        {
          'title': 'Tomato Base',
          'desc': 'Pour in the tomato puree, chili powder, and salt. Cook on medium heat until the oil begins to separate from the mixture.',
        },
        {
          'title': 'Simmer & Serve',
          'desc': 'Add the rice and 2 cups of water. Cover and cook on low heat for 12-15 minutes. Garnish with fresh herbs before serving.',
        },
      ],
    },
    {
      'title': 'Savory Chicken Stew',
      'description': 'Rich, protein-packed comfort food. Excellent for meal prep and using up root vegetables.', // Unique description 2
      'cookTime': '40 min',
      'serves': '4 Pers',
      'calories': '480 kcal',
      'badge': 'HIGH PROTEIN',
      'rating': '4.9 (98 reviews)',
      'image': 'assets/images/chicken stew.jpg',
      'ingredients': ['Chicken', 'Potatoes', 'Onions'],
      'detailedIngredients': [
        {'name': '500g Chicken Thighs', 'missing': false},
        {'name': '2 Large Potatoes, diced', 'missing': false},
        {'name': '1 Onion, chopped', 'missing': false},
      ],
      'detailedInstructions': [
        {
          'title': 'Sear the Chicken',
          'desc': 'Season chicken thighs with salt and pepper. Sear in a pot on medium-high heat until golden brown on both sides.',
        },
        {
          'title': 'Add Veggies',
          'desc': 'Toss in the chopped onions and minced garlic, sautéing for 2 minutes until fragrant.',
        },
        {
          'title': 'Simmer the Stew',
          'desc': 'Add diced potatoes and chicken broth. Cover and let it simmer on medium-low heat for 30 minutes until tender.',
        },
      ],
    },
    {
      'title': 'Pantry Shakshuka',
      'description': 'The ultimate brunch dish made with just eggs and tomatoes. Zesty and satisfying.', // Unique description 3
      'cookTime': '20 min',
      'serves': 2,
      'calories': '290 kcal',
      'badge': 'QUICK BRUNCH',
      'rating': '4.7 (210 reviews)',
      'image': 'assets/images/pantry.jpg',
      'ingredients': ['Eggs', 'Tomatoes', 'Onions'],
      'detailedIngredients': [
        {'name': '3 Fresh Eggs', 'missing': false},
        {'name': '4 Tomatoes, diced', 'missing': false},
        {'name': '1 Onion, sliced', 'missing': false},
      ],
      'detailedInstructions': [
        {
          'title': 'Make the Sauce',
          'desc': 'Sauté sliced onions and diced tomatoes in a skillet with olive oil until they break down into a thick sauce.',
        },
        {
          'title': 'Add Eggs',
          'desc': 'Create small wells in the tomato mixture and crack the eggs directly into the wells.',
        },
        {
          'title': 'Cover & Cook',
          'desc': 'Cover the skillet with a lid and cook for 5-8 minutes until the egg whites are set but yolks are still runny.',
        },
      ],
    },

    {
      'title': 'Creamy Tomato Basil Butter Beans',
      'description': 'A creamy, comforting dish made with simple pantry ingredients. Perfect for a quick weeknight dinner.',
      'cookTime': '25 min',
      'serves': '2 Pers',
      'calories': '340 kcal',
      'badge': 'PANTRY FAVORITE',
      'rating': '4.9 (142 reviews)',
      'image': 'assets/images/beans butter.jpg',
      'ingredients': ['Butter Beans', 'Tomatoes', 'Garlic', 'Basil'],
      'detailedIngredients': [
        {'name': '1 can Butter Beans, drained', 'missing': false},
        {'name': '1 cup Crushed Tomatoes', 'missing': false},
        {'name': '2 cloves Garlic, minced', 'missing': false},
        {'name': 'Fresh Basil Leaves', 'missing': true},
      ],
      'detailedInstructions': [
        {
          'title': 'Sauté Aromatics & Garlic',
          'desc': 'Heat olive oil in a large skillet over medium heat. Add the minced garlic and sauté gently for 1 minute until fragrant and lightly golden, being careful not to burn it.',
        },
        {
          'title': 'Simmer the Tomato Base',
          'desc': 'Pour in the crushed tomatoes, season with salt and black pepper. Lower the heat and let the sauce simmer uncovered for 8–10 minutes until it thickens and deepens in flavor.',
        },
        {
          'title': 'Enrich with Cream',
          'desc': 'Stir in the heavy cream (or coconut milk) into the simmering tomato sauce, whisking gently until smooth and creamy.',
        },
        {
          'title': 'Incorporate Butter Beans',
          'desc': 'Add the drained butter beans directly into the creamy sauce. Toss gently to coat and let simmer for 5–7 minutes so the beans absorb all the rich flavors.',
        },
        {
          'title': 'Garnish & Serve',
          'desc': 'Remove from heat, top generously with freshly torn basil leaves and an extra drizzle of olive oil. Serve hot with crusty bread or over rice.',
        },
      ],
    },
  ];
}

class _RecipeDetailPageState extends State<RecipeDetailPage> {
  late int _servings;
  bool _isFavorited = false;

  Map<String, dynamic> get _recipe {
    if (widget.recipe.isEmpty) return RecipeDetailPage._allRecipes.first;

    final matchingRecipe = RecipeDetailPage._allRecipes.firstWhere(
      (recipe) => recipe['title'] == widget.recipe['title'],
      orElse: () => <String, dynamic>{},
    );

    // Recipe cards contain summaries; fill in the selected dish's full details.
    // Explicit details supplied by the caller still take precedence.
    return {...matchingRecipe, ...widget.recipe};
  }

  @override
  void initState() {
    super.initState();
    final recipe = _recipe;
    _servings = recipe['serves'] ?? 2;
  }

  @override
  Widget build(BuildContext context) {
    final recipe = _recipe;
    final String title = recipe['title'] ?? 'Recipe Details';
    final String cookTime = recipe['cookTime'] ?? '15 min';
    final String calories = recipe['calories'] ?? '320 kcal';
    final String badge = recipe['badge'] ?? 'PANTRY FAVORITE';
    final String rating = recipe['rating'] ?? '4.8 (124 reviews)';
    final String image =
        recipe['image'] ??
        'https://images.unsplash.com/photo-1536304929831-ee1ca9d44906';

    final ingredients =
        (recipe['detailedIngredients'] as List?)
            ?.cast<Map<String, dynamic>>() ??
        <Map<String, dynamic>>[];
    final instructions =
        (recipe['detailedInstructions'] as List?)
            ?.cast<Map<String, dynamic>>() ??
        <Map<String, dynamic>>[];

    return Scaffold(
      backgroundColor: const Color(0xFFFFFDF5),
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(72),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 20.0,
              vertical: 12.0,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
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
                Row(
                  children: [
                    // Interactive Heart Icon Button
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: IconButton(
                        icon: Icon(
                          _isFavorited ? Icons.favorite : Icons.favorite_border,
                          color: _isFavorited
                              ? Colors.red
                              : const Color(0xFFFF9F0A),
                          size: 20,
                        ),
                        onPressed: () {
                          setState(() {
                            _isFavorited = !_isFavorited;
                          });
                        },
                      ),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: IconButton(
                        icon: const Icon(
                          Icons.share_outlined,
                          color: Color(0xFF1E242B),
                          size: 20,
                        ),
                        onPressed: () {},
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // The image and recipe scroll independently of the pinned header.
            Stack(
              children: [
                Image.network(
                  image,
                  height: 340,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                Positioned.fill(
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withValues(alpha: 0.3),
                          Colors.transparent,
                          const Color(0xFFFFFDF5).withValues(alpha: 0.9),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),

            // Content Container
            Transform.translate(
              offset: const Offset(0, -30),
              child: Container(
                padding: const EdgeInsets.all(24.0),
                decoration: const BoxDecoration(
                  color: Color(0xFFFFFDF5),
                  borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFFFE5B4)
                                .withValues(alpha: 0.5),
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(
                            badge,
                            style: const TextStyle(
                              fontSize: 11,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFFFF9F0A),
                            ),
                          ),
                        ),
                        Row(
                          children: [
                            const Icon(
                              Icons.star,
                              color: Color(0xFFFFB800),
                              size: 16,
                            ),
                            const SizedBox(width: 4),
                            Text(
                              rating,
                              style: const TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF6A707C),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 26,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1E242B),
                      ),
                    ),
                    const SizedBox(height: 16),

                    // Quick Stats Bar with Adjustable Servings
                    Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 14,
                        horizontal: 20,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(color: const Color(0xFFF3F4F6)),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _buildStatItem(Icons.access_time, 'TIME', cookTime),
                          Container(
                            height: 28,
                            width: 1,
                            color: const Color(0xFFE5E7EB),
                          ),

                          // Adjustable Servings Widget
                          Column(
                            children: [
                              Row(
                                children: const [
                                  Icon(
                                    Icons.people_outline,
                                    color: Color(0xFFFF9F0A),
                                    size: 14,
                                  ),
                                  SizedBox(width: 4),
                                  Text(
                                    'SERVES',
                                    style: TextStyle(
                                      fontSize: 10,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF9CA3AF),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 4),
                              Row(
                                children: [
                                  InkWell(
                                    onTap: () {
                                      setState(() {
                                        if (_servings > 1) _servings--;
                                      });
                                    },
                                    child: const Icon(
                                      Icons.remove_circle_outline,
                                      size: 16,
                                      color: Color(0xFFFF9F0A),
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                    ),
                                    child: Text(
                                      '$_servings Pers',
                                      style: const TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFF1E242B),
                                      ),
                                    ),
                                  ),
                                  InkWell(
                                    onTap: () {
                                      setState(() {
                                        _servings++;
                                      });
                                    },
                                    child: const Icon(
                                      Icons.add_circle_outline,
                                      size: 16,
                                      color: Color(0xFFFF9F0A),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),

                          Container(
                            height: 28,
                            width: 1,
                            color: const Color(0xFFE5E7EB),
                          ),
                          _buildStatItem(
                            Icons.local_fire_department_outlined,
                            'CAL',
                            calories,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 28),

                    // Ingredients Header
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          'Ingredients',
                          style: TextStyle(
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFF1E242B),
                          ),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 10,
                            vertical: 4,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFFE2F9EC),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            '${ingredients.length} items',
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF28C76F),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),

                    ...ingredients.map(
                      (ing) =>
                          _buildIngredientTile(ing['name'], ing['missing']),
                    ),
                    const SizedBox(height: 28),

                    // Instructions Header
                    const Text(
                      'Instructions',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1E242B),
                      ),
                    ),
                    const SizedBox(height: 16),

                    if (instructions.isEmpty)
                      const Text(
                        'Instructions are not available for this dish yet.',
                      ),
                    ...instructions.asMap().entries.map((entry) {
                      int index = entry.key + 1;
                      var step = entry.value;
                      return _buildInstructionStep(
                        index,
                        step['title']!,
                        step['desc']!,
                        index == instructions.length,
                      );
                    }),
                    const SizedBox(height: 32),

                    // Start Cooking Mode Button
                    SizedBox(
                      width: double.infinity,
                      height: 56,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFF1E242B),
                          foregroundColor: Colors.white,
                          elevation: 4,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: const [
                            Icon(Icons.play_arrow, size: 22),
                            SizedBox(width: 8),
                            Text(
                              'Start Cooking Mode',
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(IconData icon, String label, String value) {
    return Column(
      children: [
        Row(
          children: [
            Icon(icon, color: const Color(0xFFFF9F0A), size: 16),
            const SizedBox(width: 4),
            Text(
              label,
              style: const TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                color: Color(0xFF9CA3AF),
              ),
            ),
          ],
        ),
        const SizedBox(height: 4),
        Text(
          value,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1E242B),
          ),
        ),
      ],
    );
  }

  Widget _buildIngredientTile(String name, bool isMissing) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFF3F4F6)),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: const Color(0xFFFF9F0A).withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Icon(
                  Icons.restaurant,
                  color: Color(0xFFFF9F0A),
                  size: 16,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                name,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF1E242B),
                ),
              ),
            ],
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: isMissing
                  ? const Color(0xFFF3F4F6)
                  : const Color(0xFFE2F9EC),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              isMissing ? 'MISSING' : '✓',
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.bold,
                color: isMissing
                    ? const Color(0xFF9CA3AF)
                    : const Color(0xFF28C76F),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildInstructionStep(
    int number,
    String title,
    String description,
    bool isLast,
  ) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Column(
          children: [
            Container(
              width: 32,
              height: 32,
              decoration: const BoxDecoration(
                color: Color(0xFFFF9F0A),
                shape: BoxShape.circle,
              ),
              child: Center(
                child: Text(
                  '$number',
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 14,
                  ),
                ),
              ),
            ),
            if (!isLast)
              Container(width: 2, height: 70, color: const Color(0xFFFFE5B4)),
          ],
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Color(0xFF1E242B),
                ),
              ),
              const SizedBox(height: 4),
              Text(
                description,
                style: const TextStyle(
                  fontSize: 13,
                  color: Color(0xFF6A707C),
                  height: 1.4,
                ),
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ],
    );
  }
}
