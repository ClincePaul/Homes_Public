
class TextFieldValidator {

 static String? validateAge(String? value) {
    if (value != null && value.isNotEmpty) {
      final age = int.tryParse(value);
      if (age == null) {
        return 'Please enter a valid number';
      }
      if (age < 1) {
        return 'Age must be at least 1';
      }
      if (age > 150) {
        return 'Age must be 150 or less';
      }
    }
    return null;
  }

  static String? validateUserName(String? value , ) {
    if (value == null || value.isEmpty) {
      return  "This Field Can't Be Empty" ;
    } else if (int.tryParse(value) == null || int.tryParse(value) == 0) {
      return 'The Value Cannot Be Zero Or Negative';
    }
    return null; // Input is valid
  }

  static String? validatePassword(String? value) {
    if (value == null) {
      return "This Field Cannot Be Empty";
    } else if (value.isEmpty) {
      return "This Field Cannot Be Empty";
    } else if (value.length < 6 || value.length > 11) {
      return "Enter A Value Between 6-12 Chars";
    }
    return null;
  }

  static String? validateDuration(String? value) {
    if (value == null || value.isEmpty) {
      return 'Please enter time in minutes';
    } else if (int.tryParse(value) == null || int.tryParse(value) == 0) {
      return 'Please enter a valid number';
    }
    return null; // Input is valid
  }

  static String? validateName(String? value) {
    if (value == null) {
      return "This Field Can't Be Empty";
    } else if (value.isEmpty) {
      return "This Field Can't be Empty";
    } else if (value.length > 40) {
      return "Value Should Be Less Than 40";
    }
    return null;
  }

  static String? validatePhoneNumber(String? value) {
    if (value == null || value.isEmpty) {
      return 'Phone number cannot be empty';
    }
    const pattern = r'^\d{10}$';
    final regExp = RegExp(pattern);
    if (!regExp.hasMatch(value)) {
      return 'Enter a valid phone number';
    }
    return null;
  }

static String? validateWhatsappNumber(String? value) {
  const pattern = r'^\d{10}$';
  final regExp = RegExp(pattern);
  if (value != null && !regExp.hasMatch(value)) {
    return 'Enter a valid phone number';
  }
  return null;
}


  static String? validateNonEmpty(String? value) {
    if (value == null || value.isEmpty) {
      return 'This field cannot be empty';
    }
    return null;
  }

  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email cannot be empty';
    }
    const pattern = r'^[a-zA-Z0-9._]+@[a-zA-Z0-9]+\.[a-zA-Z]+$';
    final regExp = RegExp(pattern);
    if (!regExp.hasMatch(value)) {
      return 'Enter a valid email address';
    }
    return null;
  }

  static String? validateUserIdField(String? value,) {
    if (value == null || value.isEmpty) {
      return '';
    } else if (int.tryParse(value) == null) {
      return " ";
    } else if (int.parse(value) < 0) {
      return " ";
    }
    return null;
  }

  static String? validatePasswordField(String? value) {
    if (value == null || value.isEmpty) {
      return  '';
    }
    return null;
  }

 static String? validateAgeField(String? value) {
  if (value != null && value.isNotEmpty) {
    // Check if the value is in formatted format (e.g., "22Y-0M-0D")
    if (value.contains('Y') || value.contains('M') || value.contains('D')) {
      // This is a formatted age from DOB calculation, so it's valid
      return null;
    }

    final age = int.tryParse(value);
    if (age == null) {
      return 'Please enter a valid number';
    }

    if (age < 1 || age > 150) {
      return 'Age must be between 1 and 150';
    }
  }

  return null;
}


}





