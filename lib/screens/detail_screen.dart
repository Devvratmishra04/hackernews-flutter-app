import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:timeago/timeago.dart' as timeago;
import '../models/story.dart';
import '../providers/comments_provider.dart';
import '../widgets/comment_tile.dart';

class DetailScreen extends StatefulWidget {
  final Story story;

  const DetailScreen({Key? key, required this.story}) : super(key: key);

  @override
  _DetailScreenState createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  @override
  void initState() {
    super.initState();
    // Fetch comments as soon as we open the screen
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<CommentsProvider>(context, listen: false);
      provider.clear();
      if (widget.story.kids != null && widget.story.kids!.isNotEmpty) {
        provider.fetchComments(widget.story.kids);
      }
    });
  }

  String _getDomain(String? urlString) {
    if (urlString == null || urlString.isEmpty) return '';
    try {
      final uri = Uri.parse(urlString);
      return '(${uri.host})';
    } catch (e) {
      return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    final story = widget.story;
    final timeAgo = timeago.format(DateTime.fromMillisecondsSinceEpoch(story.time * 1000));
    final domain = _getDomain(story.url);

    return Scaffold(
      backgroundColor: const Color(0xFFF6F6EF),
      appBar: AppBar(
        title: const Text(
          'Hacker News',
          style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black),
        ),
        backgroundColor: const Color(0xFFFF6600),
        iconTheme: const IconThemeData(color: Colors.black),
        elevation: 0,
      ),
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Container(
              padding: const EdgeInsets.all(12.0),
              color: const Color(0xFFF6F6EF),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RichText(
                    text: TextSpan(
                      text: story.title,
                      style: const TextStyle(
                        color: Colors.black,
                        fontSize: 20,
                        fontWeight: FontWeight.w500,
                      ),
                      children: [
                        if (domain.isNotEmpty)
                          TextSpan(
                            text: ' $domain',
                            style: const TextStyle(
                              color: Colors.grey,
                              fontSize: 14,
                              fontWeight: FontWeight.normal,
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    '${story.score} points by ${story.by} $timeAgo | ${story.descendants} comments',
                    style: const TextStyle(color: Colors.grey, fontSize: 14),
                  ),
                  const SizedBox(height: 12),
                  const Divider(color: Colors.grey),
                ],
              ),
            ),
          ),
          if (story.kids == null || story.kids!.isEmpty)
            const SliverToBoxAdapter(
              child: Padding(
                padding: EdgeInsets.all(16.0),
                child: Text('No comments yet.', style: TextStyle(color: Colors.grey)),
              ),
            )
          else
            SliverList(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  final childId = story.kids![index];
                  return CommentTile(commentId: childId, depth: 0);
                },
                childCount: story.kids!.length,
              ),
            ),
        ],
      ),
    );
  }
}
