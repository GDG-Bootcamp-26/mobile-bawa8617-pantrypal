import 'package:flutter/material.dart';
import 'select_recipies_page.dart';

class SelectIngredientsPage extends StatefulWidget {
  const SelectIngredientsPage({super.key});

  @override
  State<SelectIngredientsPage> createState() => _SelectIngredientsPageState();
}

class _SelectIngredientsPageState extends State<SelectIngredientsPage> {
  final List<Map<String, dynamic>> _ingredients = [
    {'name': 'Rice', 'selected': false, 'icon': Icons.grain},
    {'name': 'Eggs', 'selected': false, 'icon': Icons.egg},
    {'name': 'Tomatoes', 'selected': false, 'icon': Icons.local_pizza},
    {'name': 'Onions', 'selected': false, 'icon': Icons.circle},
    {'name': 'Beans', 'selected': false, 'icon': Icons.blur_on},
    {'name': 'Potatoes', 'selected': false, 'icon': Icons.food_bank},
    {'name': 'Chicken', 'selected': false, 'icon': Icons.set_meal},
  ];

  @override
  Widget build(BuildContext context) {
    int selectedCount = _ingredients
        .where((item) => item['selected'] == true)
        .length;

    return Scaffold(
      backgroundColor: const Color(0xFFFFFDF5),
      body: SafeArea(
        child: Column(
          children: [
            // Custom App Bar
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 24.0,
                vertical: 16.0,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  // Back Button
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
                  // Title
                  const Text(
                    'Select Ingredients',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF1E242B),
                    ),
                  ),
                  // Info Button
                  Container(
                    decoration: BoxDecoration(
                      color: const Color(0xFFFF9F0A),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: IconButton(
                      icon: const Icon(
                        Icons.info_outline,
                        color: Colors.white,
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
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Pick what you have in your pantry.',
                    style: TextStyle(
                      fontSize: 14,
                      color: Color(0xFF6A707C),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Container(
                    width: 105,
                    height: 3,
                    decoration: BoxDecoration(
                      color: const Color(0xFFFF9F0A),
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),

            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                itemCount: _ingredients.length,
                itemBuilder: (context, index) {
                  final item = _ingredients[index];
                  final isSelected = item['selected'] as bool;

                  return Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: const Color(0xFFF3F4F6)),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withValues(alpha: 0.02),
                          blurRadius: 6,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: ListTile(
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 4,
                      ),
                      leading: Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: const Color(0xFFFFFDF5),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: const Color(0xFFE5E7EB)),
                        ),
                        child: Icon(
                          item['icon'],
                          color: const Color(0xFFFF9F0A),
                          size: 22,
                        ),
                      ),
                      title: Text(
                        item['name'],
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF1E242B),
                        ),
                      ),
                      trailing: Checkbox(
                        value: isSelected,
                        activeColor: const Color(0xFFFF9F0A),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(6),
                        ),
                        side: const BorderSide(
                          color: Color(0xFFD1D5DB),
                          width: 1.5,
                        ),
                        onChanged: (bool? value) {
                          setState(() {
                            item['selected'] = value ?? false;
                          });
                        },
                      ),
                      onTap: () {
                        setState(() {
                          item['selected'] = !isSelected;
                        });
                      },
                    ),
                  );
                },
              ),
            ),

            Container(
              padding: const EdgeInsets.all(20.0),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(24),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.05),
                    blurRadius: 10,
                    offset: const Offset(0, -4),
                  ),
                ],
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        '$selectedCount items selected',
                        style: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF6A707C),
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            for (var item in _ingredients) {
                              item['selected'] = false;
                            }
                          });
                        },
                        child: const Text(
                          'Clear All',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: Color(0xFFFF9F0A),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: ElevatedButton(
                        onPressed: () {
                          final selectedIngredientNames = _ingredients
                              .where((item) => item['selected'] == true)
                              .map((item) => item['name'] as String)
                              .toList();

                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => SelectRecipiesPage(
                                selectedIngredients: selectedIngredientNames,
                              ),
                            ),
                          );
                        },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFFF9F0A),
                        foregroundColor: Colors.white,
                        elevation: 4,
                        shadowColor: const Color(0xFFFF9F0A).withValues(alpha: 0.4),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: const [
                          Text(
                            'Find Recipes',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(width: 8),
                          Icon(Icons.arrow_forward, size: 20),
                        ],
                      ),
                    ),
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

class RecipeSuggestionsPage extends StatelessWidget {
  const RecipeSuggestionsPage({super.key, required this.selectedIngredients});

  final List<String> selectedIngredients;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Recipe Suggestions')),
      body: selectedIngredients.isEmpty
          ? const Center(child: Text('Select ingredients to find recipes.'))
          : ListView(
              padding: const EdgeInsets.all(24),
              children: [
                const Text(
                  'Selected ingredients',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                ...selectedIngredients.map(
                  (ingredient) => ListTile(
                    leading: const Icon(Icons.restaurant_menu),
                    title: Text(ingredient),
                  ),
                ),
              ],
            ),
    );
  }
}
