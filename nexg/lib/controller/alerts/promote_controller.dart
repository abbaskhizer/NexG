import 'package:get/get.dart';
import 'package:nexg/Modal/promote_modal.dart';

class PromoteController extends GetxController {
  final stats = <PromoteStat>[
    PromoteStat(
      title: 'Total Reach',
      value: '77.3K',
      type: PromoteStatType.reach,
    ),
    PromoteStat(
      title: 'Avg Engagement',
      value: '11.1%',
      type: PromoteStatType.engagement,
    ),
  ];

  final campaigns = <PromoteCampaign>[
    PromoteCampaign(
      org: 'IYRES',
      status: 'Active',
      title: 'Say No To Drugs',
      reach: '45.2K',
      engagement: '12.8%',
      statusType: CampaignStatus.active,
    ),
    PromoteCampaign(
      org: 'JBSN',
      status: 'Active',
      title: 'Youth Skills Program 2025',
      reach: '32.1K',
      engagement: '9.4%',
      statusType: CampaignStatus.active,
    ),
    PromoteCampaign(
      org: 'IYC KUL',
      status: 'Scheduled',
      title: 'Flood Preparedness Guide',
      reach: '—',
      engagement: '—',
      statusType: CampaignStatus.scheduled,
    ),
    PromoteCampaign(
      org: 'IYRES',
      status: 'Draft',
      title: 'Mental Health Awareness',
      reach: '—',
      engagement: '—',
      statusType: CampaignStatus.draft,
    ),
  ];

  void onNewPoster() {}

  void onEditCampaign(PromoteCampaign item) {}
}
