import 'package:flutter_test/flutter_test.dart';
import 'package:chemmaster/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  testWidgets('ChemMaster opens the Portuguese home screen when Portuguese is saved', (tester) async {
    SharedPreferences.setMockInitialValues({'chemmaster.language': 'pt'});
    await tester.pumpWidget(const ChemMasterApp());
    await tester.pumpAndSettle();
    expect(find.text('ChemMaster'), findsOneWidget);
    expect(find.text('Química, com mais clareza.'), findsOneWidget);
  });

  testWidgets('ChemMaster applies a saved English language choice', (tester) async {
    SharedPreferences.setMockInitialValues({'chemmaster.language': 'en'});
    await tester.pumpWidget(const ChemMasterApp());
    await tester.pumpAndSettle();
    expect(find.text('Chemistry, made clearer.'), findsOneWidget);
    expect(find.text('Química, com mais clareza.'), findsNothing);
  });
}
