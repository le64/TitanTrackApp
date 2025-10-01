import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';
import '../models/album.dart';

class AlbumProvider extends ChangeNotifier {
  List<Album> _albums = [];
  bool _isLoading = false;
  String? _error;

  List<Album> get albums => _albums;
  bool get isLoading => _isLoading;
  String? get error => _error;

  Future<void> fetchAlbums() async {
    _isLoading = true;
    _error = null;
    try {
      final response = await http.get(
        Uri.parse('https://titan-tunes-0-0-1.onrender.com/albums/all'),
      );
      if (response.statusCode == 200) {
        final List data = json.decode(response.body);
        _albums = data.map((json) => Album.fromJson(json)).toList();
      } else {
        _error = 'Erreur serveur: ${response.statusCode}';
        _albums = [];
      }
    } catch (e) {
      _error = 'Erreur réseau';
      _albums = [];
    }
    _isLoading = false;
    notifyListeners();
  }

  Future<bool> createAlbum({
    required String titreAlbum,
    required String artisteTrackingId,
    required String imageAlbum,
  }) async {
    final url =
        Uri.parse('https://titan-tunes-0-0-1.onrender.com/albums/create');
    final body = {
      "titreAlbum": titreAlbum,
      "artisteTrackingId": artisteTrackingId,
      "imageAlbum": imageAlbum,
    };
    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: json.encode(body),
      );
      if (response.statusCode == 201) {
        final album = Album.fromJson(json.decode(response.body));
        _albums.insert(0, album);
        notifyListeners();
        return true;
      } else {
        _error = 'Erreur création: ${response.statusCode}';
        notifyListeners();
        return false;
      }
    } catch (e) {
      _error = 'Erreur réseau';
      notifyListeners();
      return false;
    }
  }

  Future<Album?> getAlbumDetail(String trackingId) async {
    final url = Uri.parse(
        'https://titan-tunes-0-0-1.onrender.com/albums/get/$trackingId');
    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        return Album.fromJson(json.decode(response.body));
      } else {
        _error = 'Erreur récupération: ${response.statusCode}';
        notifyListeners();
        return null;
      }
    } catch (e) {
      _error = 'Erreur réseau';
      notifyListeners();
      return null;
    }
  }

  Future<bool> updateAlbum({
    required String trackingId,
    required String titreAlbum,
    required String artisteTrackingId,
    required String imageAlbum,
  }) async {
    final url = Uri.parse(
        'https://titan-tunes-0-0-1.onrender.com/albums/update/$trackingId');
    final body = {
      "titreAlbum": titreAlbum,
      "artisteTrackingId": artisteTrackingId,
      "imageAlbum": imageAlbum,
    };
    try {
      final response = await http.put(
        url,
        headers: {'Content-Type': 'application/json'},
        body: json.encode(body),
      );
      if (response.statusCode == 200) {
        final updatedAlbum = Album.fromJson(json.decode(response.body));
        final idx = _albums.indexWhere((a) => a.trackingId == trackingId);
        if (idx != -1) {
          _albums[idx] = updatedAlbum;
          notifyListeners();
        }
        return true;
      } else {
        _error = 'Erreur modification: ${response.statusCode}';
        notifyListeners();
        return false;
      }
    } catch (e) {
      _error = 'Erreur réseau';
      notifyListeners();
      return false;
    }
  }

  Future<bool> deleteAlbum(String trackingId) async {
    final url = Uri.parse(
        'https://titan-tunes-0-0-1.onrender.com/albums/delete/$trackingId');
    try {
      final response = await http.delete(url);
      if (response.statusCode == 204) {
        _albums.removeWhere((a) => a.trackingId == trackingId);
        notifyListeners();
        return true;
      } else {
        _error = 'Erreur suppression: ${response.statusCode}';
        notifyListeners();
        return false;
      }
    } catch (e) {
      _error = 'Erreur réseau';
      notifyListeners();
      return false;
    }
  }
}
