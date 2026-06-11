import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:lottery/app.dart';

void main() {
  testWidgets('App launches splash screen', (tester) async {
    await tester.pumpWidget(ProviderScope(child: LottoApp()));
    await tester.pump();
    expect(find.text('LottoWin'), findsOneWidget);
    await tester.pump(const Duration(seconds: 3));
  });
}
