import 'package:ghar_manager/pages/onboarding_page/onboarding_page_two.dart';
import 'package:ghar_manager/theme/app_color.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingOne extends StatelessWidget {
  const OnboardingOne({super.key});

  // Go to the next page
  void goToNext(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const OnboardingTwo()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Picture icon
            const Card(
              color: AppColor.bell,
              child: Padding(
                padding: EdgeInsets.all(40),
                child: Icon(
                  Icons.hotel_outlined,
                  size: 100,
                  color: AppColor.heading,
                ),
              ),
            ),

            const SizedBox(height: 40),

            // Title
            const Text(
              "Find Hotels",
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: AppColor.heading,
              ),
            ),

            const SizedBox(height: 15),

            // Description
            const Text(
              "Find hotels and apartments in Kathmandu, Pokhara and Lalitpur with prices in Nepali rupees.",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),

            const SizedBox(height: 30),

            // Page number
            const Text(
              "1 / 3",
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 30),

            // Next button
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  goToNext(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColor.primary,
                  foregroundColor: Colors.white,
                ),
                child: const Text("Next"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
