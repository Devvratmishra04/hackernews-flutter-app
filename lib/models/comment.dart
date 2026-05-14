class Comment {
  final int id;
  final String? text;
  final String? by;
  final int time;
  final List<int>? kids;
  final int? parent;
  final bool deleted;
  final bool dead;

  Comment({
    required this.id,
    this.text,
    this.by,
    required this.time,
    this.kids,
    this.parent,
    this.deleted = false,
    this.dead = false,
  });

  factory Comment.fromJson(Map<String, dynamic> json) {
    return Comment(
      id: json['id'] ?? 0,
      text: json['text'],
      by: json['by'],
      time: json['time'] ?? 0,
      kids: json['kids'] != null ? List<int>.from(json['kids']) : null,
      parent: json['parent'],
      deleted: json['deleted'] ?? false,
      dead: json['dead'] ?? false,
    );
  }
}
