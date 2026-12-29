int? jsonIntFromDynamic(Object? value) {
  if (value == null) {
    return null;
  }

  if (value is int) {
    return value;
  }

  if (value is double) {
    if (!value.isFinite) {
      return null;
    }

    return value.toInt();
  }

  if (value is String) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) {
      return null;
    }

    final parsedInt = int.tryParse(trimmed);
    if (parsedInt != null) {
      return parsedInt;
    }

    final parsedDouble = double.tryParse(trimmed);
    if (parsedDouble != null && parsedDouble.isFinite) {
      return parsedDouble.toInt();
    }
  }

  return null;
}

double? jsonDoubleFromDynamic(Object? value) {
  if (value == null) {
    return null;
  }

  if (value is num) {
    final result = value.toDouble();
    if (!result.isFinite) {
      return null;
    }

    return result;
  }

  if (value is String) {
    final trimmed = value.trim();
    if (trimmed.isEmpty) {
      return null;
    }

    final parsedDouble = double.tryParse(trimmed);
    if (parsedDouble != null && parsedDouble.isFinite) {
      return parsedDouble;
    }
  }

  return null;
}

int jsonIntRequiredFromDynamic(Object? value, [int defaultValue = 0]) {
  return jsonIntFromDynamic(value) ?? defaultValue;
}

double jsonDoubleRequiredFromDynamic(Object? value, [double defaultValue = 0.0]) {
  return jsonDoubleFromDynamic(value) ?? defaultValue;
}

bool? jsonBoolFromDynamic(Object? value) {
  if (value == null) {
    return null;
  }

  if (value is bool) {
    return value;
  }

  if (value is num) {
    return value != 0;
  }

  if (value is String) {
    final normalized = value.trim().toLowerCase();
    if (normalized.isEmpty) {
      return null;
    }

    if (normalized == 'true' || normalized == '1') {
      return true;
    }

    if (normalized == 'false' || normalized == '0') {
      return false;
    }
  }

  return null;
}

bool jsonBoolRequiredFromDynamic(Object? value, [bool defaultValue = false]) {
  return jsonBoolFromDynamic(value) ?? defaultValue;
}

String? jsonStringFromDynamic(Object? value) {
  if (value == null) {
    return null;
  }

  if (value is String) {
    return value;
  }

  if (value is num || value is bool) {
    return value.toString();
  }

  return null;
}

String? jsonNonEmptyString(Object? value) {
  final raw = jsonStringFromDynamic(value)?.trim();
  if (raw == null || raw.isEmpty) {
    return null;
  }

  return raw;
}

Map<String, dynamic> jsonMapFromDynamic(Object? value) {
  if (value is Map<String, dynamic>) {
    return value;
  }

  if (value is Map) {
    return Map<String, dynamic>.from(value);
  }

  return const <String, dynamic>{};
}

int? parseIsoEpochMs(Object? value) {
  final raw = jsonNonEmptyString(value);
  if (raw == null) {
    return null;
  }

  return DateTime.tryParse(raw)?.millisecondsSinceEpoch;
}

List<String> jsonStringListFromDynamic(Object? value) {
  if (value is! List) {
    return const <String>[];
  }

  return value.map((entry) => jsonStringFromDynamic(entry)).whereType<String>().toList(growable: false);
}
