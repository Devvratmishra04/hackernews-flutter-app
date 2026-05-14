class Story {
  final int id;
  final String title;
  final String? url;
  final int score;
  final String by;
  final int time;
  final int descendants;
  final List<int>? kids;

  Story({
    required this.id,
    required this.title,
    this.url,
    required this.score,
    required this.by,
    required this.time,
    required this.descendants,
    this.kids,
  });

  factory Story.fromJson(Map<String, dynamic> json) {
    return Story(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      url: json['url'],
      score: json['score'] ?? 0,
      by: json['by'] ?? '',
      time: json['time'] ?? 0,
      descendants: json['descendants'] ?? 0,
      kids: json['kids'] != null ? List<int>.from(json['kids']) : null,
    );
  }
}
