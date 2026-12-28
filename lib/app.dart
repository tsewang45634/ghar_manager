import 'package:ghar_manager/pages/splash_page.dart';
import 'package:material_ui/material_ui.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Ghar Manager",
      theme: ThemeData(fontFamily: 'Poppins'),
      home: const SplashPage(),
    );
  }
}
