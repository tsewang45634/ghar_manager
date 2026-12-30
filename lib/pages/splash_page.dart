import 'package:ghar_manager/pages/onboarding_page/onboarding_page_one.dart';
import 'package:ghar_manager/theme/app_color.dart';
import 'package:ghar_manager/widgets/my_button.dart';
import 'package:ghar_manager/widgets/my_textfield.dart';
import 'package:material_ui/material_ui.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  // Go to the first onboarding page
  void goToOnboarding(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const OnboardingOne()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.formBackground,

      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(25),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),

              // App Logo
              Container(
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: AppColor.heading,
                  borderRadius: BorderRadius.circular(25),
                ),
                child: const Icon(
                  Icons.home_outlined,
                  size: 65,
                  color: Colors.white,
                ),
              ),

              const SizedBox(height: 25),

              // App Name
              const MyText(
                text: "Ghar Manager",
                style: TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                  color: AppColor.heading,
                ),
              ),

              const SizedBox(height: 12),

              // Tagline
              const MyText(
                text: "Book and manage hotels in Nepal",
                style: TextStyle(fontSize: 15, color: Colors.grey),
              ),

              const SizedBox(height: 8),

              const MyText(
                text: "Your stay, your comfort, your way.",
                style: TextStyle(fontSize: 13, color: AppColor.tagline),
              ),

              const Spacer(),

              // Get Started Button
              SizedBox(
                width: double.infinity,
                child: FilledButtonTheme(
                  data: FilledButtonThemeData(
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColor.primary,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 16),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ),
                  child: MyButton(
                    text: "Get Started",
                    onPressed: () {
                      goToOnboarding(context);
                    },
                  ),
                ),
              ),

              const SizedBox(height: 20),

              const MyText(
                text: "Ghar Manager",
                style: TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
