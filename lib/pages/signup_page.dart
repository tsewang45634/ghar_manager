import 'package:ghar_manager/pages/dashboard_page.dart';
import 'package:ghar_manager/theme/app_color.dart';
import 'package:ghar_manager/widgets/my_button.dart';
import 'package:ghar_manager/widgets/my_textfield.dart';
import 'package:material_ui/material_ui.dart';

class SignupModel {
  String? validateInput(String? value) {
    if (value == null || value.isEmpty) {
      return 'This field is required';
    }
    return null;
  }

  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'This field is required';
    }
    if (!value.contains('@')) {
      return 'Enter a valid email';
    }
    return null;
  }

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

  void signup() {
    if (!formKey.currentState!.validate()) return;

    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const DashboardPage()),
    );
  }

  // Common input decoration
  InputDecoration inputDecoration(String label, IconData icon) {
    return InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, color: AppColor.logo),
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(vertical: 16, horizontal: 15),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColor.fieldBorder),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12),
        borderSide: const BorderSide(color: AppColor.primary),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.formBackground,

      appBar: AppBar(
        title: const MyText(
          text: "Create Account",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: AppColor.heading,
          ),
        ),
        centerTitle: true,
        backgroundColor: AppColor.formBackground,
        elevation: 0,
        iconTheme: const IconThemeData(color: AppColor.heading),
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(22),

        child: Form(
          key: formKey,

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 10),

              const MyText(
                text: "Create Your Account",
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: AppColor.title,
                ),
              ),

              const SizedBox(height: 8),

              const MyText(
                text: "Fill in your details to get started.",
                style: TextStyle(fontSize: 14, color: Colors.grey),
              ),

              const SizedBox(height: 25),

              // Personal Information
              const MyText(
                text: "Personal Information",
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: AppColor.heading,
                ),
              ),

              const SizedBox(height: 15),

              // Full Name
              TextFormField(
                controller: nameController,
                decoration: inputDecoration("Full Name", Icons.person_outline),
                validator: signupModel.validateInput,
              ),

              const SizedBox(height: 15),

              // Email
              TextFormField(
                controller: emailController,
                keyboardType: TextInputType.emailAddress,
                decoration: inputDecoration(
                  "Email Address",
                  Icons.email_outlined,
                ),
                validator: signupModel.validateEmail,
              ),

              const SizedBox(height: 15),

              // Phone
              TextFormField(
                controller: phoneController,
                keyboardType: TextInputType.phone,
                decoration: inputDecoration(
                  "Phone Number",
                  Icons.phone_outlined,
                ),
                validator: signupModel.validateInput,
              ),

              const SizedBox(height: 15),

              // Age
              TextFormField(
                controller: ageController,
                keyboardType: TextInputType.number,
                decoration: inputDecoration(
                  "Age",
                  Icons.calendar_today_outlined,
                ),
                validator: signupModel.validateInput,
              ),

              const SizedBox(height: 15),

              // Gender
              DropdownButtonFormField<String>(
                initialValue: gender,
                decoration: inputDecoration("Gender", Icons.people_outline),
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

              const SizedBox(height: 25),

              // Account Type
              const MyText(
                text: "Account Type",
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: AppColor.heading,
                ),
              ),

              const SizedBox(height: 15),

              DropdownButtonFormField<String>(
                initialValue: role,
                decoration: inputDecoration(
                  "Sign up as",
                  Icons.account_circle_outlined,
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

              // Hotel Owner Information
              if (role == "Hotel Owner") ...[
                const SizedBox(height: 25),

                const MyText(
                  text: "Hotel Information",
                  style: TextStyle(
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                    color: AppColor.heading,
                  ),
                ),

                const SizedBox(height: 15),

                TextFormField(
                  controller: hotelNameController,
                  decoration: inputDecoration(
                    "Hotel Name",
                    Icons.hotel_outlined,
                  ),
                  validator: signupModel.validateInput,
                ),

                const SizedBox(height: 15),

                TextFormField(
                  controller: hotelAddressController,
                  decoration: inputDecoration(
                    "Hotel Address",
                    Icons.location_on_outlined,
                  ),
                  validator: signupModel.validateInput,
                ),
              ],

              const SizedBox(height: 25),

              // Security Information
              const MyText(
                text: "Security",
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.bold,
                  color: AppColor.heading,
                ),
              ),

              const SizedBox(height: 15),

              // Password
              TextFormField(
                controller: passwordController,
                obscureText: true,
                decoration: inputDecoration("Password", Icons.lock_outline),
                validator: signupModel.validateInput,
              ),

              const SizedBox(height: 15),

              // Confirm Password
              TextFormField(
                controller: confirmPasswordController,
                obscureText: true,
                decoration: inputDecoration(
                  "Confirm Password",
                  Icons.lock_reset_outlined,
                ),
                validator: (value) {
                  return signupModel.validateConfirmPassword(
                    value,
                    passwordController.text,
                  );
                },
              ),

              const SizedBox(height: 30),

              // Sign Up Button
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
                  child: MyButton(text: "Create Account", onPressed: signup),
                ),
              ),

              const SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}