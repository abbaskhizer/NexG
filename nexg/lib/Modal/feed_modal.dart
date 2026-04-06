enum FeedStatType { alert, campaign, reach }

class FeedStat {
  final String title;
  final String value;
  final FeedStatType type;

  FeedStat({required this.title, required this.value, required this.type});
}

class FeedUpdate {
  final String org;
  final String tag;
  final String title;
  final String subtitle;
  final String source;
  final String time;
  final bool isAlert;
  final String filterType;

  FeedUpdate({
    required this.org,
    required this.tag,
    required this.title,
    required this.subtitle,
    required this.source,
    required this.time,
    required this.isAlert,
    required this.filterType,
  });
}
