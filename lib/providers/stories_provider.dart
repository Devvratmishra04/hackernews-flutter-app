import 'package:flutter/material.dart';
import '../models/story.dart';
import '../services/hn_api.dart';

class StoriesProvider extends ChangeNotifier {
  final HnApi _api = HnApi();
  List<Story> _stories = [];
  bool _isLoading = false;
  String? _errorMessage;

  List<Story> get stories => _stories;
  bool get isLoading => _isLoading;
  String? get errorMessage => _errorMessage;

  Future<void> fetchTopStories() async {
    _isLoading = true;
    _errorMessage = null;
    notifyListeners();

    try {
      final ids = await _api.getTopStoryIds();
      // Fetch only the top 30
      final topIds = ids.take(30).toList();
      
      final futures = topIds.map((id) => _api.getStory(id));
      _stories = await Future.wait(futures);
    } catch (e) {
      _errorMessage = e.toString();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
