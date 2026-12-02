import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:golden_toolkit/golden_toolkit.dart';
import 'package:widgettesting/ui/widgets/ingredient_card.dart';

Widget _buildWrappedWidget(Widget child) {
  return MaterialApp(
    home: Scaffold(body: ListView(children: [child])),
  );
}

void main() {
  const mockIngredientName = 'colby jack cheese';
  group('IngredientCard', () {
    testWidgets('can build', (tester) async {
      await tester.pumpWidget(
        _buildWrappedWidget(
          IngredientCard(
            name: mockIngredientName,
            initiallyChecked: false,
            evenRow: true,
            onChecked: (isChecked) {},
          ),
        ),
      );

      final cardFinder = find.byType(IngredientCard);
      final titleFinder = find.text(mockIngredientName);

      expect(cardFinder, findsOneWidget);
      expect(titleFinder, findsOneWidget);
    });

    testWidgets('can be checked when tapped', (tester) async {
      var isChecked = false;
      await tester.pumpWidget(
        _buildWrappedWidget(
          IngredientCard(
            name: mockIngredientName,
            initiallyChecked: isChecked,
            evenRow: true,
            onChecked: (newValue) {
              isChecked = newValue;
            },
          ),
        ),
      );

      final cardFinder = find.byType(IngredientCard);

      await tester.tap(cardFinder);
      await tester.pumpAndSettle();

      final checkboxFinder = find.byType(Checkbox);

      expect(checkboxFinder, findsOneWidget);
      expect(isChecked, isTrue);
    });
  });

  // 1、生成goldens图片
  // flutter test test\ui\widgets\ingredient_card_test.dart --plain-name "can support light theme" --update-goldens
  // 成功生成golden图片时，图片目录test\widgets\goldens\xxxx_test.png
  // 2、修改代码
  // 3、进行测试
  // flutter test test\ui\widgets\ingredient_card_test.dart --plain-name "can support light theme"
  // 4、测试失败会在test\widgets\failures\下生成当前代码的图片，当前代码与golden图片的合成图
  group('Golden Tests - IngredientCard', () {
    testGoldens('can support light theme', (tester) async {
      final builder = GoldenBuilder.grid(columns: 2, widthToHeightRatio: 1)
        ..addScenario(
          'Light - Unchecked',
          IngredientCard(
            name: mockIngredientName,
            initiallyChecked: false,
            evenRow: true,
            onChecked: (newValue) {},
          ),
        )
        ..addScenario(
          'Light - Checked',
          IngredientCard(
            name: mockIngredientName,
            initiallyChecked: true,
            evenRow: true,
            onChecked: (newValue) {},
          ),
        )
        ..addScenario(
          'Light - Odd - Unchecked',
          IngredientCard(
            name: mockIngredientName,
            initiallyChecked: false,
            evenRow: false,
            onChecked: (newValue) {},
          ),
        )
        ..addScenario(
          'Light - Odd - Checked',
          IngredientCard(
            name: mockIngredientName,
            initiallyChecked: true,
            evenRow: false,
            onChecked: (newValue) {},
          ),
        );
      await tester.pumpWidgetBuilder(
        builder.build(),
        wrapper: materialAppWrapper(theme: ThemeData.light()),
      );
      await screenMatchesGolden(tester, 'light_ingredient_card');
    });
  });
}
