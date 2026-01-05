import 'package:flutter/material.dart';
import 'screens/home_tabs.dart';
import 'package:provider/provider.dart';
import 'providers/journal_progress_provider.dart';
import 'providers/map_progress_provider.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  final journalProvider = JournalProgressProvider()..load();
  final mapProvider = MapProgressProvider()..load();
  runApp(
      MultiProvider(
        providers: [
          ChangeNotifierProvider.value(value: journalProvider),
          ChangeNotifierProvider.value(value: mapProvider),
    ],
        child: const MyApp(),
      ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        brightness: Brightness.dark,

        scaffoldBackgroundColor: const Color(0xFF121212),

        colorScheme: const ColorScheme.dark(
          primary: Color(0xFFB39DDB),     // violeta libro
          secondary: Color(0xFF9575CD),
          surface: Color(0xFF1E1E1E),
        ),

        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF1C1B22),
          foregroundColor: Color(0xFFEDE7F6),
          elevation: 0,
          centerTitle: true,
        ),

        textTheme: const TextTheme(
          bodyMedium: TextStyle(color: Color(0xFFE0E0E0)),
          titleMedium: TextStyle(
            color: Color(0xFFF3E5F5),
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      home: const HomeTabs(),
    );
  }
}
