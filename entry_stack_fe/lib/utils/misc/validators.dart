import 'package:entry_stack/extensions/extensions.dart';

class Validators {
  static String? emailValidator(String? value, bool isRequired) {
    if (isRequired) {
      if (value == null || value.isEmpty) {
        return "This field is required";
      }
      if (value.isValidEmail == false) {
        return "Email is invalid";
      }
    }
    return null;
  }

  static String? dateValidator(String? value, bool isRequired) {
    if (isRequired) {
      if (value == null || value.isEmpty) {
        return "Provide a valid date";
      }
    }
    return null;
  }
}
