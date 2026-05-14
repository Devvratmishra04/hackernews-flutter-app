import 'package:flutter/material.dart';
import '../models/comment.dart';
import '../services/hn_api.dart';

class CommentsProvider extends ChangeNotifier {
  final HnApi _api = HnApi();
  
  // Cache of comments loaded so far: map of id -> Comment
  final Map<int, Comment> _comments = {};
  
  // Set of comment IDs that are currently being fetched
  final Set<int> _loadingComments = {};

  Map<int, Comment> get comments => _comments;

  bool isLoading(int id) => _loadingComments.contains(id);

  Future<void> fetchComments(List<int>? kids) async {
    if (kids == null || kids.isEmpty) return;

    for (int id in kids) {
      if (!_comments.containsKey(id) && !_loadingComments.contains(id)) {
        _loadingComments.add(id);
        notifyListeners();

        try {
          final comment = await _api.getComment(id);
          _comments[id] = comment;
          // Recursively fetch children if any
          if (comment.kids != null && comment.kids!.isNotEmpty) {
            fetchComments(comment.kids);
          }
        } catch (e) {
          // In case of error, just remove from loading and proceed
        } finally {
          _loadingComments.remove(id);
          notifyListeners();
        }
      }
    }
  }

  void clear() {
    _comments.clear();
    _loadingComments.clear();
    notifyListeners();
  }
}
