import 'package:intl/intl.dart';

extension DateTimeExtensions on DateTime {
  String toShortDate([String? locale]) => DateFormat.MMMd(locale).format(this);
}
