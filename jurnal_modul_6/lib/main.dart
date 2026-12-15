import 'package:flutter/material.dart';
import 'package:jurnal_modul_6/home_page.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Jurnal Modul 6',
      theme: ThemeData(colorScheme: .fromSeed(seedColor: Colors.deepPurple)),
      builder: (context, child) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(child: child ?? const SizedBox.shrink()),
            Builder(
              builder: (context) {
                final colorScheme = Theme.of(context).colorScheme;
                return Directionality(
                  textDirection: TextDirection.ltr,
                  child: Material(
                    color: colorScheme.primaryContainer,
                    child: SafeArea(
                      top: false,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 10,
                        ),
                        child: Text(
                          'Virza Absyar Rasydan - 103082400034',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: colorScheme.onPrimaryContainer,
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ],
        );
      },
      home: const HomePage(),
    );
  }
}
