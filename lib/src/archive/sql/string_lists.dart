import 'dart:convert';

// Ordered lists occupy their own columns. Keep null distinct from an empty list.
String? encodeSqlStringList(List<String>? values) =>
    values == null ? null : jsonEncode(values);

List<String>? decodeSqlStringList(String? value) =>
    value == null ? null : (jsonDecode(value) as List).cast<String>();
