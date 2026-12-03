import 'package:arzybiking/core/setup/startup_screen.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatelessWidget {
  const MainApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Arzy Biking',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const StartupScreen(),
    );
  }
}
