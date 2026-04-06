import 'package:get/get.dart';
import 'package:nexg/Modal/feed_modal.dart';

class FeedController extends GetxController {
  final selectedFilterIndex = 0.obs;

  final filters = <String>['All Updates', 'Federal', 'Local'];

  final stats = <FeedStat>[
    FeedStat(title: 'Active\nAlerts', value: '3', type: FeedStatType.alert),
    FeedStat(title: 'Campaigns', value: '7', type: FeedStatType.campaign),
    FeedStat(title: 'Reach', value: '142K', type: FeedStatType.reach),
  ];

  final allUpdates = <FeedUpdate>[
    FeedUpdate(
      org: 'JBSN',
      tag: 'Policy Update',
      title: 'New Youth Development Policy 2025',
      subtitle:
          'Federal government announces comprehensive youth empowerment program targeting skill development across all states.',
      source: 'jbsn.gov.my',
      time: '2h ago',
      isAlert: false,
      filterType: 'Federal',
    ),
    FeedUpdate(
      org: 'IYRES',
      tag: 'Campaign',
      title: 'Drug Prevention Awareness Campaign',
      subtitle:
          'National anti-drug awareness drive launching in Q1 2025. All district offices to coordinate local outreach programs.',
      source: 'iyres.gov.my',
      time: '4h ago',
      isAlert: false,
      filterType: 'Federal',
    ),
    FeedUpdate(
      org: 'IYC KUL',
      tag: 'Alert',
      title: 'Community Safety Alert — Kuala Lumpur',
      subtitle:
          'Flash flood warning issued for low-lying areas in central KL. Residents advised to stay alert and follow evacuation routes.',
      source: 'iyckl.org.my',
      time: '30m ago',
      isAlert: true,
      filterType: 'Local',
    ),
    FeedUpdate(
      org: 'IYRES',
      tag: 'Scheme',
      title: 'Mental Health Support Scheme',
      subtitle:
          'New subsidized counseling program for youth aged 15-30. Registration opens January 15, 2025.',
      source: 'iyres.gov.my',
      time: '8h ago',
      isAlert: false,
      filterType: 'Federal',
    ),
  ];

  final updates = <FeedUpdate>[].obs;

  @override
  void onInit() {
    super.onInit();
    applyFilter();
  }

  void changeFilter(int index) {
    selectedFilterIndex.value = index;
    applyFilter();
  }

  void applyFilter() {
    final selected = filters[selectedFilterIndex.value];

    if (selected == 'All Updates') {
      updates.assignAll(allUpdates);
      return;
    }

    updates.assignAll(
      allUpdates.where((item) => item.filterType == selected).toList(),
    );
  }
}
