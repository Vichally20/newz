// lib/core/utils/date_formatter.dart
import 'package:intl/intl.dart'; // You'll need to add intl to pubspec.yaml if you use it

class DateFormatter {
  static String formatPublishedDate(String dateString) {
    // This is a very basic example. You'd parse the string to DateTime
    // and then format it properly. For now, just return the string.
    try {
      // Assuming dateString is in a format like "2023-10-26T10:00:00Z"
      final dateTime = DateTime.parse(dateString);
      // Example: Oct 26, 2023
      return DateFormat.yMMMd().format(dateTime); // e.g., "Oct 26, 2023"
    } catch (e) {
      return dateString; // Fallback if parsing fails
    }
  }
}