import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:workex_jobs_flutter/controller/dashboard_controller.dart';
import 'package:workex_jobs_flutter/pages/chat/my_chat_view.dart';
import 'package:workex_jobs_flutter/pages/feed/my_feed_view.dart';
import 'package:workex_jobs_flutter/pages/my_attendance/attendance_view.dart';
import 'package:workex_jobs_flutter/pages/payment/my_payment_view.dart';
import 'package:workex_jobs_flutter/pages/staff_dashboard/widget/home_view.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';

class TabNavigationItem {
  TabNavigationItem({
    required this.page,
    required this.title,
    required this.icon,
  });

  final Widget page;
  final String title;
  final Icon icon;
  static List<TabNavigationItem> items(BuildContext context) {
    final DashboardController controller = Get.find<DashboardController>();

    return [
      TabNavigationItem(
        page: const HomeView(),
        icon: const Icon(Icons.home),
        title: controller.getMenuHome(0),
      ),
      /*TabNavigationItem(
          page: const MyPaymentView(),
          icon: const Icon(Icons.currency_rupee_outlined),
          title: 'Payment',
        ),
        TabNavigationItem(
          page: const MyChatView(),
          icon: const Icon(Icons.chat),
          title: 'Chats',
        ),
        TabNavigationItem(
          page: const MyFeedView(),
          icon: const Icon(Icons.bolt),
          title: 'My Feed',
        ),*/
      TabNavigationItem(
        page: const AttendanceView(),
        icon: const Icon(Icons.people_alt_rounded),
        title: controller.getMenuHome(1),
      ),
    ];
  }
}
