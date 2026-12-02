import 'package:flutter/material.dart';
import 'select_ingredients_page.dart';
import 'select_recipies_page.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              const SizedBox(height: 24),
              _buildFeaturedCard(),
              const SizedBox(height: 28),
              _buildWelcomeText(),
              const SizedBox(height: 16),
              _buildDescription(),
              const SizedBox(height: 32),
              _buildActionButtons(),
              const SizedBox(height: 32),
              _buildSocialProof(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: const Color(0xFFFF9F0A),
            borderRadius: BorderRadius.circular(12),
          ),
          child: const Icon(Icons.restaurant, color: Colors.white, size: 24),
        ),
        const SizedBox(width: 12),
        const Text(
          'PantryPal',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Color(0xFF1E242B),
          ),
        ),
      ],
    );
  }

  Widget _buildFeaturedCard() {
    return Stack(
      alignment: Alignment.bottomLeft,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: Image.network(
            'https://images.unsplash.com/photo-1540420773420-3366772f4999',
            height: 240,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(16.0),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.1),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  padding: const EdgeInsets.all(6),
                  decoration: const BoxDecoration(
                    color: Color(0xFFE2F9EC),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.eco,
                    color: Color(0xFF28C76F),
                    size: 16,
                  ),
                ),
                const SizedBox(width: 8),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: const [
                    Text(
                      'FRESH IDEAS',
                      style: TextStyle(
                        fontSize: 10,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey,
                      ),
                    ),
                    Text(
                      '1,200+ Recipes',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF1E242B),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildWelcomeText() {
    return RichText(
      text: const TextSpan(
        style: TextStyle(
          fontSize: 32,
          fontWeight: FontWeight.bold,
          color: Color(0xFF1E242B),
          height: 1.2,
        ),
        children: [
          TextSpan(text: 'Welcome to your\n'),
          TextSpan(
            text: 'kitchen assistant!',
            style: TextStyle(color: Color(0xFFFF9F0A)),
          ),
        ],
      ),
    );
  }

  Widget _buildDescription() {
    return const Text(
      "Select what ingredients you have, and we'll show you what you can cook today.",
      style: TextStyle(fontSize: 15, color: Color(0xFF6A707C), height: 1.5),
    );
  }

  Widget _buildActionButtons() {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          height: 54,
          child: ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const SelectIngredientsPage(),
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
                Icon(Icons.format_list_bulleted, size: 20),
                SizedBox(width: 8),
                Text(
                  'Select Ingredients',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 16),
        SizedBox(
          width: double.infinity,
          height: 54,
          child: OutlinedButton(
            onPressed: () {
              final allAvailableIngredients = [
              'Rice', 
              'Eggs', 
              'Tomatoes', 
              'Onions', 
              'Beans', 
              'Potatoes', 
              'Chicken'
            ];
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => SelectRecipiesPage(
                  selectedIngredients: allAvailableIngredients,
                ),
              ),
            );
          },
            style: OutlinedButton.styleFrom(
              foregroundColor: const Color(0xFF1E242B),
              side: const BorderSide(color: Color(0xFFE5E7EB), width: 1.5),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: const [
                Icon(Icons.search, size: 20, color: Color(0xFF1E242B)),
                SizedBox(width: 8),
                Text(
                  'Browse All Recipes',
                  style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSocialProof() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          width: 70,
          height: 24,
          child: Stack(
            children: [
              Positioned(
                left: 0,
                child: _buildAvatar('https://i.pravatar.cc/100?img=1'),
              ),
              Positioned(
                left: 16,
                child: _buildAvatar('https://i.pravatar.cc/100?img=2'),
              ),
              Positioned(
                left: 32,
                child: _buildAvatar('https://i.pravatar.cc/100?img=3'),
              ),
            ],
          ),
        ),
        const SizedBox(width: 8),
        const Text(
          'Joined by 10k+ home chefs',
          style: TextStyle(
            fontSize: 12,
            color: Color(0xFF9CA3AF),
            fontWeight: FontWeight.w500,
          ),
        ),
      ],
    );
  }

  Widget _buildAvatar(String url) {
    return Container(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 2),
      ),
      child: CircleAvatar(radius: 10, backgroundImage: NetworkImage(url)),
    );
  }
}
