import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/space_item.dart';

class ApiService {
  static const String baseUrl = 'https://api.spaceflightnewsapi.net/v4';

  Future<List<SpaceItem>> fetchArticles() async {
    return await _fetchItems('articles');
  }

  Future<List<SpaceItem>> fetchBlogs() async {
    return await _fetchItems('blogs');
  }

  Future<List<SpaceItem>> fetchReports() async {
    return await _fetchItems('reports');
  }

  Future<SpaceItem> fetchItemDetail(String type, int id) async {
    final response = await http.get(Uri.parse('$baseUrl/$type/$id/'));

    if (response.statusCode == 200) {
      return SpaceItem.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to load item detail');
    }
  }

  Future<List<SpaceItem>> _fetchItems(String endpoint) async {
    final response = await http.get(Uri.parse('$baseUrl/$endpoint/'));

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      final results = data['results'] as List;
      return results.map((json) => SpaceItem.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load $endpoint');
    }
  }
}
