import 'dart:convert';

import 'package:feech_font_en_example/main.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('previews each registered family and updates custom text', (
    tester,
  ) async {
    await tester.pumpWidget(const FontShowcaseApp());

    final manifest =
        jsonDecode(await rootBundle.loadString('FontManifest.json')) as List;
    const prefix = 'packages/feech_font_en/';
    final registeredFamilies = manifest
        .map((entry) => entry['family'] as String)
        .where((family) => family.startsWith(prefix))
        .map((family) => family.substring(prefix.length))
        .toSet();
    expect(fontFamilies.toSet(), registeredFamilies);

    for (final family in fontFamilies) {
      final sample = tester.widget<Text>(
        find.byKey(ValueKey('sample-$family')),
      );
      expect(sample.style?.fontFamily, 'packages/feech_font_en/$family');
      expect(sample.data, contains('The quick brown fox'));
    }

    await tester.enterText(
      find.byKey(const Key('sample-input')),
      'Hello fonts',
    );
    await tester.pump();

    for (final family in fontFamilies) {
      final sample = tester.widget<Text>(
        find.byKey(ValueKey('sample-$family')),
      );
      expect(sample.data, 'Hello fonts');
    }
  });
}
