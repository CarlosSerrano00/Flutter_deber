import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:flutter_app/main.dart';

void main() {
  testWidgets('Muestra los sitios y sus imágenes', (tester) async {
    await tester.pumpWidget(const MyApp());

    const expectedPlaces = {
      'Campamento del lago Oeschinen': 'images/lake.jpg',
      'Torre Eiffel': 'images/torreeiffel.jpg',
      'Machu Picchu': 'images/machupicchu.jpg',
      'Taj Mahal': 'images/tajmahal.jpg',
      'Gran Muralla China': 'images/granmurallachina.jpg',
      'Coliseo Romano': 'images/coliseoromano.jpg',
      'Pirámides de Guiza': 'images/piramidedeguiza.jpg',
      'Petra': 'images/petra.jpg',
      'Cristo Redentor': 'images/cristoredentor.jpg',
      'Ópera de Sídney': 'images/operadesidney.jpg',
      'Cataratas del Iguazú': 'images/cataratasdeiguazu.jpg',
    };

    expect(find.byType(PlaceSection), findsNWidgets(expectedPlaces.length));
    for (final entry in expectedPlaces.entries) {
      final section = find.byWidgetPredicate(
        (widget) => widget is PlaceSection && widget.place.name == entry.key,
      );
      expect(section, findsOneWidget);
      expect(
        tester
            .widget<ImageSection>(
              find.descendant(of: section, matching: find.byType(ImageSection)),
            )
            .image,
        entry.value,
      );
      expect(
        (await rootBundle.load(entry.value)).lengthInBytes,
        greaterThan(0),
      );
    }

    expect(find.text('Sitios turísticos'), findsOneWidget);
    expect(
      MaterialLocalizations.of(tester.element(find.byType(Scaffold)))
          .copyButtonLabel,
      'Copiar',
    );
    expect(find.text('LLAMAR'), findsNWidgets(11));
    expect(find.text('RUTA'), findsNWidgets(11));
    expect(find.text('COMPARTIR'), findsNWidgets(11));
    expect(tester.takeException(), isNull);
  });

  testWidgets(
    'Los favoritos son independientes y conservan su estado al desplazarse',
    (tester) async {
      await tester.pumpWidget(const MyApp());

      Finder section(String name) => find.byWidgetPredicate(
        (widget) => widget is PlaceSection && widget.place.name == name,
      );
      Finder within(String name, Finder matching) =>
          find.descendant(of: section(name), matching: matching);

      await tester.ensureVisible(find.text('Torre Eiffel'));
      await tester.pumpAndSettle();
      await tester.tap(within('Torre Eiffel', find.byType(IconButton)));
      await tester.pump();

      expect(
        within('Torre Eiffel', find.byIcon(Icons.star_border)),
        findsOneWidget,
      );
      expect(within('Torre Eiffel', find.text('40')), findsOneWidget);
      expect(within('Machu Picchu', find.byIcon(Icons.star)), findsOneWidget);
      expect(within('Machu Picchu', find.text('41')), findsOneWidget);

      await tester.ensureVisible(find.text('Cataratas del Iguazú'));
      await tester.pumpAndSettle();
      await tester.ensureVisible(find.text('Torre Eiffel'));
      await tester.pumpAndSettle();
      expect(within('Torre Eiffel', find.text('40')), findsOneWidget);
      await tester.tap(within('Torre Eiffel', find.byType(IconButton)));
      await tester.pump();
      expect(within('Torre Eiffel', find.byIcon(Icons.star)), findsOneWidget);
      expect(within('Torre Eiffel', find.text('41')), findsOneWidget);
      expect(tester.takeException(), isNull);
    },
  );
}
