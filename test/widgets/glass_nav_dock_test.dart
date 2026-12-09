import 'package:easy_remote/core/widgets/glass_nav_dock.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('floating dock switches tabs on tap, in RTL', (tester) async {
    var selected = 0;
    await tester.pumpWidget(
      MaterialApp(
        home: Directionality(
          textDirection: TextDirection.rtl,
          child: StatefulBuilder(
            builder: (context, setState) => Scaffold(
              extendBody: true,
              body: const SizedBox.expand(),
              bottomNavigationBar: GlassNavDock(
                selectedIndex: selected,
                onSelected: (i) => setState(() => selected = i),
                destinations: const [
                  GlassNavDestination(icon: Icons.home_rounded, label: 'בית'),
                  GlassNavDestination(icon: Icons.auto_awesome_rounded, label: 'פעולות חכמות'),
                  GlassNavDestination(icon: Icons.widgets_rounded, label: 'ווידג\'טים'),
                  GlassNavDestination(icon: Icons.tune_rounded, label: 'הגדרות'),
                ],
              ),
            ),
          ),
        ),
      ),
    );
    expect(find.byType(BackdropFilter), findsOneWidget);
    await tester.tap(find.text('הגדרות'));
    await tester.pumpAndSettle();
    expect(selected, 3);
    // In RTL the first tab sits at the right edge.
    expect(
      tester.getCenter(find.text('בית')).dx,
      greaterThan(tester.getCenter(find.text('הגדרות')).dx),
    );
  });
}
