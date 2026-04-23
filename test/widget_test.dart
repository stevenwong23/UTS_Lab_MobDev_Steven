import 'package:flutter_test/flutter_test.dart';
import 'package:uts_news_app/main.dart';

void main() {
  testWidgets('App loads test', (WidgetTester tester) async {
    await tester.pumpWidget(MyApp());

    expect(find.text('News App'), findsOneWidget);
  });
}