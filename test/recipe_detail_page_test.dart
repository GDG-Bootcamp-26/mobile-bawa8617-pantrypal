import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kitchen_demo/screens/recipe_detail_page.dart';

void main() {
  const dishes = [
    ('Classic Tomato Rice', 'Prepare the Rice', '1 cup Basmati Rice'),
    ('Savory Chicken Stew', 'Sear the Chicken', '500g Chicken Thighs'),
    ('Pantry Shakshuka', 'Make the Sauce', '3 Fresh Eggs'),
    (
      'Creamy Tomato Basil Butter Beans',
      'Sauté Aromatics & Garlic',
      '1 can Butter Beans, drained',
    ),
  ];

  Future<void> showRecipe(
    WidgetTester tester,
    Map<String, dynamic> recipe,
  ) async {
    tester.view.physicalSize = const Size(1400, 2400);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    // Keep image loading independent of network access in widget tests.
    final recorder = ui.PictureRecorder();
    Canvas(recorder).drawColor(Colors.white, BlendMode.src);
    final image = await recorder.endRecording().toImage(1, 1);
    const imageUrl = 'https://example.com/recipe.png';
    final provider = NetworkImage(imageUrl);
    PaintingBinding.instance.imageCache.putIfAbsent(
      provider,
      () => OneFrameImageStreamCompleter(Future.value(ImageInfo(image: image))),
    );
    addTearDown(PaintingBinding.instance.imageCache.clear);

    await tester.pumpWidget(
      MaterialApp(
        home: RecipeDetailPage(recipe: {...recipe, 'image': imageUrl}),
      ),
    );
    await tester.pumpAndSettle();
  }

  for (final (title, firstStep, ingredient) in dishes) {
    testWidgets('$title resolves its own details from a summary', (
      tester,
    ) async {
      await showRecipe(tester, {'title': title});

      expect(find.text(firstStep), findsOneWidget);
      expect(find.text(ingredient), findsOneWidget);
      for (final (otherTitle, otherStep, _) in dishes) {
        if (otherTitle != title) {
          expect(find.text(otherStep), findsNothing);
        }
      }
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('explicit instructions override the stored dish instructions', (
    tester,
  ) async {
    await showRecipe(tester, {
      'title': 'Classic Tomato Rice',
      'detailedInstructions': [
        {'title': 'Custom step', 'desc': 'Custom preparation instructions.'},
      ],
    });

    expect(find.text('Custom step'), findsOneWidget);
    expect(find.text('Prepare the Rice'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('header stays fixed and usable while the recipe scrolls', (
    tester,
  ) async {
    await showRecipe(tester, {'title': 'Classic Tomato Rice'});
    tester.view.physicalSize = const Size(900, 700);
    await tester.pumpAndSettle();

    final backArrow = find.byIcon(Icons.arrow_back_ios_new);
    final initialPosition = tester.getTopLeft(backArrow);
    final scrollable = tester.state<ScrollableState>(find.byType(Scrollable));
    scrollable.position.jumpTo(scrollable.position.maxScrollExtent);
    await tester.pumpAndSettle();

    expect(scrollable.position.pixels, greaterThan(0));
    expect(tester.getTopLeft(backArrow), initialPosition);
    expect(backArrow.hitTestable(), findsOneWidget);
    await tester.tap(find.byIcon(Icons.favorite_border));
    await tester.pump();
    expect(find.byIcon(Icons.favorite), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('unknown dishes do not show rice instructions', (tester) async {
    await showRecipe(tester, {'title': 'Another dish'});

    expect(
      find.text('Instructions are not available for this dish yet.'),
      findsOneWidget,
    );
    expect(find.text('Prepare the Rice'), findsNothing);
    expect(find.text('1 cup Basmati Rice'), findsNothing);
    expect(tester.takeException(), isNull);
  });
}
