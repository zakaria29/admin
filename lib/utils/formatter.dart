import 'package:intl/intl.dart';

class Formatter {
  static String formatCurrency(String priceString) {
    double price = double.parse(priceString);

    // Format as currency
    String formattedPrice = NumberFormat.currency(
      locale: 'id_ID', // Change to your locale, e.g., 'id_ID' for Indonesian
      symbol: 'Rp ', // Change to 'Rp' for Rupiah, '€' for Euro, etc.
      decimalDigits: 2, // Number of decimal places
    ).format(price);
    return formattedPrice;
  }

  static String formatDateTimeID(DateTime dateTime) {
    return "${_twoDigits(dateTime.day)}-${_twoDigits(dateTime.month)}-${dateTime.year} "
        "${_twoDigits(dateTime.hour)}:${_twoDigits(dateTime.minute)}:${_twoDigits(dateTime.second)}";
  }

  /// Helper function to add leading zero if needed
  static String _twoDigits(int n) {
    return n.toString().padLeft(
      2,
      '0',
    ); // Ensures two-digit format (e.g., 01, 09)
  }
}
