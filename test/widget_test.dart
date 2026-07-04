import 'package:flutter_test/flutter_test.dart';
import 'package:sysind/main.dart';

void main() {
  testWidgets('SysInd app smoke test', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(const SysIndApp());

    // Verify that the app title is displayed
    expect(find.text('SysInd'), findsOneWidget);
    
    // Verify hero section text
    expect(find.text('Connect, active, and\neasy access\ndigital world'), findsOneWidget);
    
    // Verify buttons
    expect(find.text('Create an account'), findsOneWidget);
    expect(find.text('Log in'), findsOneWidget);
    
    // Verify bottom navigation items
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Features'), findsOneWidget);
    expect(find.text('Security'), findsOneWidget);
    expect(find.text('Help'), findsOneWidget);
    expect(find.text('About'), findsOneWidget);
  });
}
