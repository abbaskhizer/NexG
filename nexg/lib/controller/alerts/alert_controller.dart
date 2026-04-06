import 'package:get/get.dart';
import 'package:nexg/Modal/alert_modal.dart';
import 'package:nexg/screens/alerts/raise_alert_screen.dart';

class AlertController extends GetxController {
  final alerts = <AlertItem>[
    AlertItem(
      level: 'critical',
      time: '30m ago',
      title: 'Flash Flood Warning — Central KL',
      location: '12 Districts',
      type: AlertType.critical,
    ),
    AlertItem(
      level: 'high',
      time: '2h ago',
      title: 'Haze Advisory — Northern Region',
      location: '4 States',
      type: AlertType.high,
    ),
    AlertItem(
      level: 'high',
      time: '3h ago',
      title: 'Dengue Outbreak — Selangor',
      location: '8 Districts',
      type: AlertType.high,
    ),
  ];

  final quickActions = <QuickActionItem>[
    QuickActionItem(
      title: 'Critical Alert',
      subtitle: 'Immediate broadcast',
      type: QuickActionType.critical,
    ),
    QuickActionItem(
      title: 'Edit Existing',
      subtitle: 'Modify active alerts',
      type: QuickActionType.edit,
    ),
    QuickActionItem(
      title: 'View History',
      subtitle: 'Past alerts archive',
      type: QuickActionType.history,
    ),
    QuickActionItem(
      title: 'Escalation',
      subtitle: 'Upgrade alert level',
      type: QuickActionType.escalation,
    ),
  ];

  void onRaiseAlert() {
    Get.to(RaiseAlertScreen());
  }

  void onEditAlert(AlertItem item) {}

  void onQuickAction(QuickActionItem item) {}
}
