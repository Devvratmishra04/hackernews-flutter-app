import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:provider/provider.dart';
import 'package:timeago/timeago.dart' as timeago;
import '../providers/comments_provider.dart';

class CommentTile extends StatefulWidget {
  final int commentId;
  final int depth;

  const CommentTile({Key? key, required this.commentId, this.depth = 0}) : super(key: key);

  @override
  _CommentTileState createState() => _CommentTileState();
}

class _CommentTileState extends State<CommentTile> {
  bool _isCollapsed = false;

  @override
  Widget build(BuildContext context) {
    return Consumer<CommentsProvider>(
      builder: (context, provider, child) {
        if (provider.isLoading(widget.commentId)) {
          return const Padding(
            padding: EdgeInsets.all(8.0),
            child: SizedBox(
              height: 20,
              width: 20,
              child: CircularProgressIndicator(strokeWidth: 2),
            ),
          );
        }

        final comment = provider.comments[widget.commentId];
        
        if (comment == null) {
          return const SizedBox.shrink();
        }

        if (comment.deleted || comment.dead) {
          return const SizedBox.shrink();
        }

        final timeAgo = timeago.format(DateTime.fromMillisecondsSinceEpoch(comment.time * 1000));
        
        // Define colors that fit the Hacker News theme
        final bgColor = widget.depth % 2 == 0 ? Colors.white : const Color(0xFFF6F6EF);

        return Container(
          color: bgColor,
          padding: EdgeInsets.only(left: widget.depth > 0 ? 12.0 : 8.0, right: 8.0, top: 8.0, bottom: 4.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        _isCollapsed = !_isCollapsed;
                      });
                    },
                    child: Text(
                      _isCollapsed ? '[+]' : '[–]',
                      style: const TextStyle(color: Colors.grey, fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    comment.by ?? 'anonymous',
                    style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    timeAgo,
                    style: const TextStyle(color: Colors.grey, fontSize: 13),
                  ),
                ],
              ),
              if (!_isCollapsed) ...[
                if (comment.text != null)
                  Html(
                    data: comment.text!,
                    style: {
                      "body": Style(
                        margin: Margins.zero,
                        padding: HtmlPaddings.zero,
                        fontSize: FontSize(14.0),
                      ),
                      "p": Style(
                        margin: Margins.only(top: 4, bottom: 4),
                      )
                    },
                  ),
                if (comment.kids != null && comment.kids!.isNotEmpty)
                  Padding(
                    padding: const EdgeInsets.only(left: 8.0),
                    child: Column(
                      children: comment.kids!
                          .map((childId) => CommentTile(
                                commentId: childId,
                                depth: widget.depth + 1,
                              ))
                          .toList(),
                    ),
                  ),
              ]
            ],
          ),
        );
      },
    );
  }
}
