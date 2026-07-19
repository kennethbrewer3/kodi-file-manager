import 'package:xml/xml.dart';

extension NfoXmlElementX on XmlElement {
  String? textOf(String name) {
    final el = getElement(name);
    if (el == null) return null;
    final text = el.innerText.trim();
    return text.isEmpty ? null : text;
  }

  String requiredTextOf(String name, {String fallback = ''}) {
    return textOf(name) ?? fallback;
  }

  int? intOf(String name) {
    final raw = textOf(name);
    if (raw == null) return null;
    return int.tryParse(raw);
  }

  double? doubleOf(String name) {
    final raw = textOf(name);
    if (raw == null) return null;
    return double.tryParse(raw);
  }

  DateTime? dateOf(String name) {
    final raw = textOf(name);
    if (raw == null) return null;
    // Kodi uses YYYY-MM-DD or YYYY-MM-DD HH:MM:SS
    final normalized = raw.contains('T') ? raw : raw.replaceFirst(' ', 'T');
    return DateTime.tryParse(normalized);
  }

  bool? boolOf(String name) {
    final raw = textOf(name);
    if (raw == null) return null;
    switch (raw.toLowerCase()) {
      case 'true':
      case 'yes':
      case '1':
        return true;
      case 'false':
      case 'no':
      case '0':
        return false;
      default:
        return null;
    }
  }

  List<String> textsOf(String name) {
    return findElements(name)
        .map((e) => e.innerText.trim())
        .where((e) => e.isNotEmpty)
        .toList();
  }
}

void addTextChild(XmlBuilder builder, String name, Object? value) {
  if (value == null) {
    builder.element(name);
    return;
  }
  builder.element(name, nest: value.toString());
}

void addOptionalTextChild(XmlBuilder builder, String name, Object? value) {
  if (value == null) {
    builder.element(name);
    return;
  }
  final text = value.toString();
  if (text.isEmpty) {
    builder.element(name);
    return;
  }
  builder.element(name, nest: text);
}

String formatKodiDate(DateTime? value, {bool withTime = false}) {
  if (value == null) return '';
  final y = value.year.toString().padLeft(4, '0');
  final m = value.month.toString().padLeft(2, '0');
  final d = value.day.toString().padLeft(2, '0');
  if (!withTime) return '$y-$m-$d';
  final hh = value.hour.toString().padLeft(2, '0');
  final mm = value.minute.toString().padLeft(2, '0');
  final ss = value.second.toString().padLeft(2, '0');
  return '$y-$m-$d $hh:$mm:$ss';
}

String formatRatingValue(double value) {
  return value.toStringAsFixed(6);
}
