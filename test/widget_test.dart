import 'package:flutter_test/flutter_test.dart';
import 'package:uniserve_unimas/main.dart';
import 'package:uniserve_unimas/pages/home_page.dart';

void main() {
  testWidgets('HomePage displays app title and auth buttons', (tester) async {
    await tester.pumpWidget(const UniServeApp(home: HomePage()));

    expect(find.text('UniServe UNIMAS'), findsOneWidget);
    expect(find.text('New User Account'), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);
  });
}
