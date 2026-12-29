class ListeningActivityStats {
  ListeningActivityStats({
    required Map<int, double> dailyListeningSeconds,
    required this.loadedPages,
    required this.loadedSessions,
  }) : dailyListeningSeconds = Map.unmodifiable(dailyListeningSeconds);

  const ListeningActivityStats.empty()
    : dailyListeningSeconds = const <int, double>{},
      loadedPages = 0,
      loadedSessions = 0;

  final Map<int, double> dailyListeningSeconds;
  final int loadedPages;
  final int loadedSessions;

  double totalForLastDays(int days, {DateTime? reference}) {
    if (days <= 0) {
      return 0;
    }

    final end = dayKeyFromDate(reference ?? DateTime.now());
    var total = 0.0;

    for (var offset = 0; offset < days; offset++) {
      total += dailyListeningSeconds[end - offset] ?? 0;
    }

    return total;
  }

  List<double> valuesForLastDays(int days, {DateTime? reference}) {
    if (days <= 0) {
      return const <double>[];
    }

    final end = dayKeyFromDate(reference ?? DateTime.now());
    final start = end - days + 1;

    return List<double>.generate(days, (index) {
      return dailyListeningSeconds[start + index] ?? 0;
    }, growable: false);
  }
}

int dayKeyFromDate(DateTime value) {
  final local = value.toLocal();
  final date = DateTime.utc(local.year, local.month, local.day);
  return date.millisecondsSinceEpoch ~/ Duration.millisecondsPerDay;
}

DateTime dayFromKey(int key) {
  final date = DateTime.fromMillisecondsSinceEpoch(key * Duration.millisecondsPerDay, isUtc: true);
  return DateTime(date.year, date.month, date.day);
}
