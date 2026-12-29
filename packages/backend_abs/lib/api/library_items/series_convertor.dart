import 'package:backend_abs/api/library_items/series.dart';
import 'package:json_annotation/json_annotation.dart';

class SeriesConverter implements JsonConverter<List<Series>?, dynamic> {
  const SeriesConverter();

  @override
  List<Series>? fromJson(dynamic json) {
    if (json == null) {
      return null;
    } else if (json is List) {
      return json.map<Series>((e) {
        if (e is Map<String, dynamic>) {
          return Series.fromJson(e);
        }
        if (e is Map) {
          return Series.fromJson(Map<String, dynamic>.from(e));
        }
        throw Exception('Invalid JSON entry format for series');
      }).toList();
    } else if (json is Map<String, dynamic>) {
      return [Series.fromJson(json)];
    } else if (json is Map) {
      return [Series.fromJson(Map<String, dynamic>.from(json))];
    } else {
      throw Exception('Invalid JSON format for series');
    }
  }

  @override
  dynamic toJson(List<Series>? series) {
    if (series == null || series.isEmpty) {
      return null;
    } else if (series.length == 1) {
      return series.first.toJson();
    } else {
      return series.map((e) => e.toJson()).toList();
    }
  }
}
