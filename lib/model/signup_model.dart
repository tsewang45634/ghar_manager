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
