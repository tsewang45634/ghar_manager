import 'package:ghar_manager/pages/splash_page.dart';
import 'package:material_ui/material_ui.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      // Use the Figtree font in the whole app
      theme: ThemeData(
        fontFamily: "Figtree",
      ),

      home: const SplashPage(),
    );
  }
}