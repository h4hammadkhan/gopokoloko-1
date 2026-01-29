import 'package:flutter/services.dart';

class CurrencyInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(TextEditingValue oldValue, TextEditingValue newValue) {
    // If the new input is empty, return it as is (without adding the dollar sign)
    if (newValue.text.isEmpty) {
      return newValue;
    }

    // Remove any previous formatting (removing $ if already present)
    String newText = newValue.text.replaceAll('\$', '');

    // Add the dollar sign back to the start of the input
    newText = '\$$newText';

    // Return the updated value with the cursor at the correct position
    return TextEditingValue(
      text: newText,
      selection: TextSelection.collapsed(offset: newText.length),
    );
  }
}
