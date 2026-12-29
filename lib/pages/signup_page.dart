import 'package:ghar_manager/pages/dashboard_page.dart';
import 'package:ghar_manager/widgets/my_button.dart';
import 'package:ghar_manager/widgets/my_textfield.dart';
import 'package:material_ui/material_ui.dart';

class SignupModel {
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

  // Check that both passwords are the same
  String? validateConfirmPassword(String? value, String password) {
    if (value == null || value.isEmpty) {
      return 'This field is required';
    }
    if (value != password) {
      return 'Passwords do not match';
    }
    return null;
  }
}

class SignupPage extends StatefulWidget {
  const SignupPage({super.key});

  @override
  State<SignupPage> createState() => _SignupPageState();
}

class _SignupPageState extends State<SignupPage> {
  final formKey = GlobalKey<FormState>();

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final phoneController = TextEditingController();
  final ageController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  final hotelNameController = TextEditingController();
  final hotelAddressController = TextEditingController();

  String role = "User";
  String gender = "Male";

  final signupModel = SignupModel();

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    phoneController.dispose();
    ageController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    hotelNameController.dispose();
    hotelAddressController.dispose();
    super.dispose();
  }

  // Sign up and go to dashboard
  void signup() {
    if (!formKey.currentState!.validate()) return;

    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const DashboardPage()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const MyText(text: "Sign Up"),
        centerTitle: true,
        backgroundColor: Colors.white,
      ),

      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Form(
            key: formKey,
            child: Column(
              children: [
                const Align(
                  alignment: Alignment.centerLeft,
                  child: MyText(
                    text: "Create Account",
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Color(0xFF456990),
                    ),
                  ),
                ),

                const Align(
                  alignment: Alignment.centerLeft,
                  child: MyText(
                    text: "Fill in your details to get started",
                    style: TextStyle(fontSize: 14, color: Colors.grey),
                  ),
                ),

                const SizedBox(height: 20),

                // Full Name
                TextFormField(
                  controller: nameController,
                  decoration: const InputDecoration(
                    labelText: "Full Name",
                    border: OutlineInputBorder(),
                  ),
                  validator: signupModel.validateInput,
                ),

                const SizedBox(height: 15),

                // Email
                TextFormField(
                  controller: emailController,
                  keyboardType: TextInputType.emailAddress,
                  decoration: const InputDecoration(
                    labelText: "Email",
                    border: OutlineInputBorder(),
                  ),
                  validator: signupModel.validateEmail,
                ),

                const SizedBox(height: 15),

                // Phone
                TextFormField(
                  controller: phoneController,
                  keyboardType: TextInputType.phone,
                  decoration: const InputDecoration(
                    labelText: "Phone",
                    border: OutlineInputBorder(),
                  ),
                  validator: signupModel.validateInput,
                ),

                const SizedBox(height: 15),

                // Age
                TextFormField(
                  controller: ageController,
                  keyboardType: TextInputType.number,
                  decoration: const InputDecoration(
                    labelText: "Age",
                    border: OutlineInputBorder(),
                  ),
                  validator: signupModel.validateInput,
                ),

                const SizedBox(height: 15),

                // Gender
                DropdownButtonFormField<String>(
                  initialValue: gender,
                  decoration: const InputDecoration(
                    labelText: "Gender",
                    border: OutlineInputBorder(),
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: "Male",
                      child: MyText(text: "Male"),
                    ),
                    DropdownMenuItem(
                      value: "Female",
                      child: MyText(text: "Female"),
                    ),
                    DropdownMenuItem(
                      value: "Other",
                      child: MyText(text: "Other"),
                    ),
                  ],
                  onChanged: (value) {
                    setState(() {
                      gender = value!;
                    });
                  },
                ),
                const SizedBox(height: 15),

                // Role
                DropdownButtonFormField<String>(
                  initialValue: role,
                  decoration: const InputDecoration(
                    labelText: "Sign up as",
                    border: OutlineInputBorder(),
                  ),
                  items: const [
                    DropdownMenuItem(
                      value: "User",
                      child: MyText(text: "User"),
                    ),
                    DropdownMenuItem(
                      value: "Hotel Owner",
                      child: MyText(text: "Hotel Owner"),
                    ),
                    DropdownMenuItem(
                      value: "Admin",
                      child: MyText(text: "Admin"),
                    ),
                  ],
                  onChanged: (value) {
                    setState(() {
                      role = value!;
                    });
                  },
                ),

                // Hotel Owner fields
                if (role == "Hotel Owner") ...[
                  const SizedBox(height: 15),

                  TextFormField(
                    controller: hotelNameController,
                    decoration: const InputDecoration(
                      labelText: "Hotel Name",
                      border: OutlineInputBorder(),
                    ),
                    validator: signupModel.validateInput,
                  ),

                  const SizedBox(height: 15),

                  TextFormField(
                    controller: hotelAddressController,
                    decoration: const InputDecoration(
                      labelText: "Hotel Address",
                      border: OutlineInputBorder(),
                    ),
                    validator: signupModel.validateInput,
                  ),
                ],

                const SizedBox(height: 15),

                // Password
                TextFormField(
                  controller: passwordController,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: "Password",
                    border: OutlineInputBorder(),
                  ),
                  validator: signupModel.validateInput,
                ),

                const SizedBox(height: 15),

                // Confirm Password
                TextFormField(
                  controller: confirmPasswordController,
                  obscureText: true,
                  decoration: const InputDecoration(
                    labelText: "Confirm Password",
                    border: OutlineInputBorder(),
                  ),
                  validator: (value) {
                    return signupModel.validateConfirmPassword(
                      value,
                      passwordController.text,
                    );
                  },
                ),

                const SizedBox(height: 25),

                // Sign Up Button
                SizedBox(
                  width: double.infinity,
                  child: FilledButtonTheme(
                    data: FilledButtonThemeData(
                      style: FilledButton.styleFrom(
                        backgroundColor: const Color(0xFF3A56E5),
                        foregroundColor: Colors.white,
                      ),
                    ),
                    child: MyButton(text: "Sign Up", onPressed: signup),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
