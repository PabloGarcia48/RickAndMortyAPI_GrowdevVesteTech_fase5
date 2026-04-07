import 'package:flutter_test/flutter_test.dart';
import 'package:rickmorty/main.dart';

void main() {
  testWidgets('renderiza o cabecalho principal', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());
    expect(find.text('Rick and Morty'), findsOneWidget);
    expect(find.text('Nome, espécie ou ID'), findsOneWidget);
  });
}
