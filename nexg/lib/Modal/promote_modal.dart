enum PromoteStatType { reach, engagement }

class PromoteStat {
  final String title;
  final String value;
  final PromoteStatType type;

  PromoteStat({required this.title, required this.value, required this.type});
}

enum CampaignStatus { active, scheduled, draft }

class PromoteCampaign {
  final String org;
  final String status;
  final String title;
  final String reach;
  final String engagement;
  final CampaignStatus statusType;

  PromoteCampaign({
    required this.org,
    required this.status,
    required this.title,
    required this.reach,
    required this.engagement,
    required this.statusType,
  });
}
