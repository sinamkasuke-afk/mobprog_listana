import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:surname_mobprog/widgets/content_image.dart';

void main() {
  testWidgets(
    'loads a bundled photo and falls back for empty and failed images',
    (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Row(
            children: [
              SizedBox.square(
                dimension: 48,
                child: ContentImage('assets/images/ube_latte.jpg'),
              ),
              ContentImage(' ', avatar: true),
              SizedBox.square(
                dimension: 48,
                child: ContentImage('https://example.invalid/photo.jpg'),
              ),
            ],
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.byIcon(Icons.person), findsOneWidget);
      expect(find.byIcon(Icons.image_outlined), findsOneWidget);
      expect(
        tester.widget<Image>(find.byType(Image).first).image,
        isA<AssetImage>(),
      );
      expect(tester.takeException(), isNull);
    },
  );
}
