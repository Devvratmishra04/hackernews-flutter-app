import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/story.dart';
import '../models/comment.dart';

class HnApi {
  static const String baseUrl = 'https://hacker-news.firebaseio.com/v0';

  Future<List<int>> getTopStoryIds() async {
    final response = await http.get(Uri.parse('$baseUrl/topstories.json'));
    if (response.statusCode == 200) {
      List<dynamic> jsonList = json.decode(response.body);
      return jsonList.cast<int>();
    } else {
      throw Exception('Failed to load top stories');
    }
  }

  Future<Story> getStory(int id) async {
    final response = await http.get(Uri.parse('$baseUrl/item/$id.json'));
    if (response.statusCode == 200) {
      return Story.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to load story');
    }
  }

  Future<Comment> getComment(int id) async {
    final response = await http.get(Uri.parse('$baseUrl/item/$id.json'));
    if (response.statusCode == 200) {
      return Comment.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to load comment');
    }
  }
}
