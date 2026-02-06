
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../viewmodels/home_controller.dart';
import 'home/home_view.dart';
import 'services/services_view.dart';
import 'store/store_view.dart';
import 'community/community_view.dart';
import 'profile/profile_view.dart';

class MainLayout extends GetView<HomeController> {
  const MainLayout({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Obx(() {
        switch (controller.activeTab) {
          case 'home':
            return const HomeView();
          case 'services':
            return const ServicesView();
          case 'store':
            return const StoreView();
          case 'community':
            return const CommunityView();
          case 'profile':
            return const ProfileView();
          default:
            return const HomeView();
        }
      }),
      bottomNavigationBar: Obx(() => Container(
        decoration: BoxDecoration(
          color: Theme.of(context).scaffoldBackgroundColor,
          border: Border(
            top: BorderSide(
              color: Theme.of(context).dividerColor.withValues(alpha: 0.1),
              width: 1,
            ),
          ),
        ),
        child: NavigationBar(
          selectedIndex: _getSelectedIndex(controller.activeTab),
          onDestinationSelected: (index) {
            controller.setActiveTab(_getTabName(index));
          },
          backgroundColor: Colors.transparent,
          indicatorColor: Colors.orange.withValues(alpha: 0.2),
          elevation: 0,
          labelBehavior: NavigationDestinationLabelBehavior.onlyShowSelected,
          destinations: const [
            NavigationDestination(
              icon: Icon(LucideIcons.home),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(LucideIcons.stethoscope),
              label: 'Services',
            ),
            NavigationDestination(
              icon: Icon(LucideIcons.shoppingBag),
              label: 'Store',
            ),
            NavigationDestination(
              icon: Icon(LucideIcons.compass),
              label: 'Community',
            ),
            NavigationDestination(
              icon: Icon(LucideIcons.user),
              label: 'Profile',
            ),
          ],
        ),
      )),
    );
  }

  int _getSelectedIndex(String tab) {
    switch (tab) {
      case 'home': return 0;
      case 'services': return 1;
      case 'store': return 2;
      case 'community': return 3;
      case 'profile': return 4;
      default: return 0;
    }
  }

  String _getTabName(int index) {
    switch (index) {
      case 0: return 'home';
      case 1: return 'services';
      case 2: return 'store';
      case 3: return 'community';
      case 4: return 'profile';
      default: return 'home';
    }
  }
}
