import 'package:ghar_manager/pages/dashboard_page.dart';
import 'package:ghar_manager/pages/signup_page.dart';
import 'package:ghar_manager/widgets/my_button.dart';
import 'package:ghar_manager/widgets/my_textfield.dart';
import 'package:material_ui/material_ui.dart';

class LoginModel {
  // Validate input fields
  String? validateInput(String? value) {
    if (value == null || value.isEmpty) {
      return 'This field is required';
    }
    return null;
  }

  // Validate email field
  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'This field is required';
    }
    if (!value.contains('@')) {
      return 'Enter a valid email';
    }
    return null;
  }
}

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final formKey = GlobalKey<FormState>();

  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  final loginModel = LoginModel();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  // Login and go to dashboard
  void login() {
    if (!formKey.currentState!.validate()) return;

    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const DashboardPage()),
    );
  }

  // Go to signup page
  void goToSignup() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const SignupPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
              children: [
                const SizedBox(height: 60),

                // App logo
                const Card(
                  color: Color(0xFF527AAB),
                  child: Padding(
                    padding: EdgeInsets.all(15),
                    child: Icon(
                      Icons.home_outlined,
                      size: 40,
                      color: Colors.white,
                    ),
                  ),
                ),

                const SizedBox(height: 15),

                const MyText(
                  text: "Ghar Manager",
                  style: TextStyle(
                    fontSize: 26,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF456990),
                  ),
                ),

                const SizedBox(height: 30),

                const Align(
                  alignment: Alignment.centerLeft,
                  child: MyText(
                    text: "Login",
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                ),

                const Align(
                  alignment: Alignment.centerLeft,
                  child: MyText(
                    text: "Welcome back, please login to continue",
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                ),

                const SizedBox(height: 20),

                // Email
                TextFormField(
                  controller: emailController,
                  decoration: const InputDecoration(
                    labelText: "Email",
                    border: OutlineInputBorder(),
                  ),
                  validator: loginModel.validateEmail,
                ),

                const SizedBox(height: 15),

                // Password
                TextFormField(
                  controller: passwordController,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: "Password",
                    border: OutlineInputBorder(),
                  ),
                  validator: loginModel.validateInput,
                ),

                const SizedBox(height: 25),

                // Login button (the theme keeps your blue colour)
                SizedBox(
                  width: double.infinity,
                  child: FilledButtonTheme(
                    data: FilledButtonThemeData(
                      style: FilledButton.styleFrom(
                        backgroundColor: const Color(0xFF3A56E5),
                        foregroundColor: Colors.white,
                      ),
                    ),
                    child: MyButton(text: "Login", onPressed: login),
                  ),
                ),

                const SizedBox(height: 15),

                // Go to signup
                TextButton(
                  onPressed: goToSignup,
                  child: const MyText(text: "Don't have an account? Sign up"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
