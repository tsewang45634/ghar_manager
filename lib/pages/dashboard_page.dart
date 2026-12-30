import 'package:ghar_manager/pages/bottom_pages/bookings_page.dart';
import 'package:ghar_manager/pages/bottom_pages/home_page.dart';
import 'package:ghar_manager/pages/bottom_pages/profile_page.dart';
import 'package:ghar_manager/pages/bottom_pages/saved_page.dart';
import 'package:ghar_manager/theme/app_color.dart';
import 'package:ghar_manager/widgets/my_button.dart';
import 'package:ghar_manager/widgets/my_textfield.dart';
import 'package:material_ui/material_ui.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int _selectedIndex = 0;

  // Pages for the bottom bar
  List<Widget> lstBottomScreen = [
    const HomePage(),
    const BookingsPage(),
    const SavedPage(),
    const ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      // Logo, app name and user name
      appBar: AppBar(
        backgroundColor: Colors.white,
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: AppColor.logo,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Icon(Icons.home_outlined, color: Colors.white),
            ),
            const SizedBox(width: 12),
            const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Ghar Manager",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Text("Guest, Tsewang Bista", style: TextStyle(fontSize: 13)),
              ],
            ),
          ],
        ),

        // Notification bell (dummy for now)
        actions: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppColor.bell,
              borderRadius: BorderRadius.circular(25),
            ),
            child: const Icon(Icons.notifications_outlined),
          ),
          const SizedBox(width: 16),
        ],
      ),

      // Bottom bar
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_month_outlined),
            label: "Bookings",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite_border),
            label: "Saved",
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: "Profile",
          ),
        ],
        backgroundColor: Colors.white,
        selectedItemColor: AppColor.primary,
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),

      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // Text and button, shown only on the Home tab
          if (_selectedIndex == 0)
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const MyText(
                    text: "Your trips",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  const MyText(text: "Tsewang, here is what is next"),
                  const SizedBox(height: 12),
                  MyButton(
                    text: "Booking details",
                    onPressed: () {
                      setState(() {
                        _selectedIndex = 1; // opens Bookings
                      });
                    },
                  ),
                ],
              ),
            ),
          Expanded(child: lstBottomScreen[_selectedIndex]),
        ],
      ),
    );
  }
}
