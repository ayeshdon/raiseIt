class StringUtils {
  StringUtils._();
  static bool isNullOrEmpty(String? s) => s == null || s.isEmpty;

  static String safe(String? s, [String defaultValue = '']) => s ?? defaultValue;

  static String truncate(String s, int maxLength) =>
      s.length <= maxLength ? s : s.substring(0, maxLength);
}