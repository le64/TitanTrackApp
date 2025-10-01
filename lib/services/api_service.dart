import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:nitchcorptest/models/album.dart';

class ApiService {
  static const baseUrl = 'https://titan-tunes-0-0-1.onrender.com';

  Future<List<Album>> fetchAlbums() async {
    final response = await http.get(Uri.parse('$baseUrl/albums/all'));
    if (response.statusCode == 200) {
      final List data = json.decode(response.body);
      return data.map((json) => Album.fromJson(json)).toList();
    } else {
      throw Exception('Failed to load albums');
    }
  }
}
