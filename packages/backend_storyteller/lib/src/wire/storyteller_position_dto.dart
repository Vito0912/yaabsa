import 'package:backend_core/backend_core.dart';
import 'package:backend_http/backend_http.dart';

class StorytellerLocatorDto {
  const StorytellerLocatorDto({
    required this.href,
    this.type,
    this.title,
    this.fragments,
    this.progression,
    this.position,
    this.totalProgression,
  });

  factory StorytellerLocatorDto.fromJson(Map<String, dynamic> json) {
    final locations = jsonMapFromDynamic(json['locations']);
    final rawFragments = locations['fragments'];
    final fragments = rawFragments is List
        ? rawFragments.map((entry) => jsonNonEmptyString(entry)).whereType<String>().toList(growable: false)
        : null;

    return StorytellerLocatorDto(
      href: jsonNonEmptyString(json['href']) ?? '',
      type: jsonNonEmptyString(json['type']),
      title: jsonNonEmptyString(json['title']),
      fragments: fragments == null || fragments.isEmpty ? null : fragments,
      progression: jsonDoubleFromDynamic(locations['progression']),
      position: jsonIntFromDynamic(locations['position']),
      totalProgression: jsonDoubleFromDynamic(locations['totalProgression']),
    );
  }

  factory StorytellerLocatorDto.fromCore(DocumentLocator locator) {
    final locations = locator.locations;
    return StorytellerLocatorDto(
      href: locator.href,
      type: locator.type,
      title: locator.title,
      fragments: locations?.fragments,
      progression: locations?.progression,
      position: locations?.position,
      totalProgression: locations?.totalProgression,
    );
  }

  final String href;
  final String? type;
  final String? title;
  final List<String>? fragments;
  final double? progression;
  final int? position;
  final double? totalProgression;

  DocumentLocator toCore() {
    final hasLocations =
        (fragments != null && fragments!.isNotEmpty) ||
        progression != null ||
        position != null ||
        totalProgression != null;

    return DocumentLocator(
      href: href,
      type: type,
      title: title,
      locations: hasLocations
          ? DocumentLocatorLocations(
              fragments: fragments,
              progression: progression,
              position: position,
              totalProgression: totalProgression,
            )
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    final locations = <String, dynamic>{
      if (fragments != null && fragments!.isNotEmpty) 'fragments': fragments,
      'progression': ?progression,
      'position': ?position,
      'totalProgression': ?totalProgression,
    };

    return <String, dynamic>{
      'href': href,
      'type': type ?? 'application/xhtml+xml',
      'title': ?title,
      'locations': locations,
    };
  }
}

class StorytellerPositionDto {
  const StorytellerPositionDto({required this.locator, this.timestampMs});

  factory StorytellerPositionDto.fromJson(Map<String, dynamic> json) {
    final locatorMap = jsonMapFromDynamic(json['locator']);
    return StorytellerPositionDto(
      locator: StorytellerLocatorDto.fromJson(locatorMap),
      timestampMs: jsonIntFromDynamic(json['timestamp']),
    );
  }

  final StorytellerLocatorDto locator;
  final int? timestampMs;

  Map<String, dynamic> toJson() {
    return <String, dynamic>{
      'locator': locator.toJson(),
      'timestamp': timestampMs ?? DateTime.now().millisecondsSinceEpoch,
    };
  }
}
