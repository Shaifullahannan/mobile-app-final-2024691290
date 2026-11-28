import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:recipe_explorer/main.dart';

void main() {
  testWidgets('Recipe Explorer app starts correctly',
      (WidgetTester tester) async {

    await tester.pumpWidget(const RecipeExplorerApp());

    expect(find.byType(MaterialApp), findsOneWidget);
  });
}