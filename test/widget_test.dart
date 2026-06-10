import 'package:flutter_test/flutter_test.dart';
import 'package:student_management_app/main.dart';

void main() {
  testWidgets('StudentManagementApp shows login screen', (WidgetTester tester) async {
    await tester.pumpWidget(const StudentManagementApp());

    expect(find.text('Student Management'), findsOneWidget);
    expect(find.text('Enterprise Education Platform'), findsOneWidget);
    expect(find.text('Sign In'), findsOneWidget);
    expect(find.byType(Form), findsOneWidget);
    expect(find.byType(TextFormField), findsNWidgets(2));
  });
}
