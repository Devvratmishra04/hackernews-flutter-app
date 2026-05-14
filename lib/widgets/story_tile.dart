import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:timeago/timeago.dart' as timeago;
import '../models/story.dart';

class StoryTile extends StatelessWidget {
  final Story story;
  final int rank;

  const StoryTile({Key? key, required this.story, required this.rank}) : super(key: key);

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
    final domain = _getDomain(story.url);
    final timeAgo = timeago.format(DateTime.fromMillisecondsSinceEpoch(story.time * 1000));

    return InkWell(
      onTap: () {
        context.push('/story/${story.id}', extra: story);
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 8.0),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              width: 30,
              child: Text(
                '$rank.',
                textAlign: TextAlign.right,
                style: const TextStyle(color: Colors.grey, fontSize: 16),
              ),
            ),
            const SizedBox(width: 8),
            const Icon(Icons.arrow_drop_up, color: Colors.grey, size: 24),
            const SizedBox(width: 4),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  RichText(
                    text: TextSpan(
                      text: story.title,
                      style: const TextStyle(color: Colors.black, fontSize: 16, fontWeight: FontWeight.w500),
                      children: [
                        if (domain.isNotEmpty)
                          TextSpan(
                            text: ' $domain',
                            style: const TextStyle(color: Colors.grey, fontSize: 13, fontWeight: FontWeight.normal),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    '${story.score} points by ${story.by} $timeAgo | ${story.descendants} comments',
                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
