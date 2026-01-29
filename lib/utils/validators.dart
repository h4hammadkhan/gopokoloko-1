String? passwordValidator(
  String password, {
  String password2 = '',
}) {
  // Regular expression to match any emoji
  RegExp emojiRegex = RegExp(
      r'[\u{1F600}-\u{1F64F}]|' // Emoticons
      r'[\u{1F300}-\u{1F5FF}]|' // Miscellaneous symbols and pictographs
      r'[\u{1F680}-\u{1F6FF}]|' // Transport and map symbols
      r'[\u{2600}-\u{26FF}]|' // Miscellaneous symbols
      r'[\u{2700}-\u{27BF}]|' // Dingbats
      r'[\u{1F1E0}-\u{1F1FF}]', // Flags
      unicode: true);

  if (emojiRegex.hasMatch(password)) {
    return 'Password should not contain emojis';
  }

  if (password2 != '') {
    if (password.isEmpty) {
      return 'Please enter your password';
    }
    if (password.isNotEmpty && password.length < 8) {
      return 'Please enter at least 8 characters';
    }
    if (password != password2) {
      return 'Password does not match';
    }
  } else {
    if (password.isEmpty) {
      return 'Please enter your password';
    }
    if (password.isNotEmpty && password.length < 8) {
      return 'Please enter at least 8 characters';
    }
  }

  return null;
}

emailValidator(String email) {
  if (email.isEmpty) {
    return 'Please enter your email address';
  }
  if (email.isNotEmpty) {
    RegExp regex = RegExp(
        r'^[a-zA-Z0-9]+([._%#+-]?[a-zA-Z0-9]+)*@[a-zA-Z0-9-]+\.[a-zA-Z]{2,}$');
    bool emailValidate = regex.hasMatch(email);
    if (emailValidate) {
      return;
    } else {
      return 'Please enter valid email address';
    }
  }
}

String? categoryNameValidator(String name) {
  if (name.isEmpty) {
    return 'Please select event category';
  }

  String pattern = r"^[a-zA-Z0-9\s_-]+$";
  RegExp regex = RegExp(pattern);

  if (!regex.hasMatch(name)) {
    return 'No special characters or emojis allowed';
  }

  return null;
}

String? nameValidator(String name) {
  if (name.isEmpty) {
    return 'Name is required';
  }

  String pattern = r"^[a-zA-Z0-9\s_-]+$";
  RegExp regex = RegExp(pattern);

  if (!regex.hasMatch(name)) {
    return 'No special characters or emojis allowed';
  }

  return null;
}

String? eventNameValidator(String name) {
  if (name.isEmpty) {
    return 'Please enter name';
  }

  return null;
}

// nameValidator(String name) {
//   if (name.isEmpty) {
//     return 'Please Enter Your Name';
//   }
// }

aboutEventValidator(String name) {
  if (name.isEmpty) {
    return 'Please enter about your event';
  }
}

aboutServiceValidator(String name) {
  if (name.isEmpty) {
    return 'Please enter about your service';
  }
}

serviceNameValidator(String name) {
  if (name.isEmpty) {
    return 'Please enter your service';
  }
}

totalticketValidator(String name) {
  if (name.isEmpty) {
    return 'Enter total tickets';
  }
}

String? ticketPriceValidator(String price) {
  if (price.isEmpty) {
    return 'Enter ticket price';
  }

  if (!price.startsWith('\$')) {
    return '\$$price';
  }
  return null;
}

speakerValidator(String name, List speaker) {
  if (speaker.isEmpty) {
    return 'Speaker not allowed to be empty';
  }
}

performerValidator(String name, List performer) {
  if (performer.isEmpty) {
    return 'Performer not allowed to be empty';
  }
}

activitiesValidator(String name, List activity) {
  if (activity.isEmpty) {
    return 'Activitites not allowed to be empty';
  }
}

addressValidator(String name) {
  if (name.isEmpty) {
    return 'Please enter your address';
  }
}

categoryValidator(String name) {
  if (name.isEmpty || name == 'null') {
    return 'Please select Your Category';
  }
}

String? discountValidator(
    String name, String selectedDiscount, double ticketPrice) {
  if (name.isEmpty) {
    return 'Please enter your discount';
  }

  // Remove $ and % before parsing
  String numericString = name.replaceAll(RegExp(r'[%$]'), '');
  double? numericValue = double.tryParse(numericString);

  if (numericValue == null || numericValue < 1) {
    return 'Please enter a valid discount';
  }

  if (selectedDiscount == "Percentage" && numericValue > 100) {
    return 'Percentage must be between 1 and 100';
  }

  if (selectedDiscount == "Fixed" && numericValue > ticketPrice) {
    return 'Discount cannot be greater than the ticket price';
  } else if (selectedDiscount == "Fixed" && numericValue == ticketPrice) {
    return 'Discount cannot be equals to the ticket price';
  }

  return null; // No validation error
}

// String? discountValidator(String name, String selectedDiscount) {
//   if (name.isEmpty) {
//     return 'Please Enter Your Discount';
//   }

//   if (selectedDiscount == "Percentage") {
//     if (!name.endsWith('%')) {
//       return 'Please enter a valid percentage (e.g., 50%)';
//     }

//     final numericPart = name.replaceAll('%', '');

//     if (double.tryParse(numericPart) == null || double.parse(numericPart) > 100 || double.parse(numericPart) < 1) {
//       return 'Percentage must be between 1% and 100%';
//     }
//   }

//   if (selectedDiscount == "fixed") {
//     if (name.contains('%')) {
//       return 'Fixed discount cannot have a percentage symbol';
//     }

//     // Check if the dollar sign is missing
//     if (!name.contains('\$')) {
//       return 'Please enter a valid fixed amount (e.g., \$50)';
//     }

//     // If the dollar sign is present, check if it's at the beginning
//     if (name.indexOf('\$') != 0) {
//       return 'Fixed amount must start with a dollar sign (e.g., \$50)';
//     }

//     final numericPart = name.replaceAll('\$', '');
//     if (double.tryParse(numericPart) == null || double.parse(numericPart) < 1) {
//       return 'Please enter a valid fixed amount (e.g., \$50)';
//     }
//   }

//   return null; // No validation error
// }

timeValidator(String time) {
  if (time.isEmpty) {
    return 'Please select event time';
  }
}

dateValidator(String date) {
  if (date.isEmpty) {
    return 'Please select event date';
  }
}

locatonValidator(String lc) {
  if (lc.isEmpty) {
    return 'Please enter your address';
  }
}

String? phoneValidator(String phone) {
  final RegExp phoneRegExp = RegExp(
    r'^\+?[1-9]\d{1,14}$', // E.164 format (international standard for phone numbers)
  );

  if (phone.isEmpty) {
    return 'Phone number is required.';
  } else if (!phoneRegExp.hasMatch(phone)) {
    return 'Enter a valid phone number (e.g., +612512630796).';
  }
  return null; // Return null if validation passes
}
