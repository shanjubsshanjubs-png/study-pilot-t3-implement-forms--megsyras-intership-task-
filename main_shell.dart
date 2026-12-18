import 'package:flutter/material.dart';

import '../core/models/app_user.dart';
import '../core/services/auth_service.dart';
import '../features/assistant/assistant_screen.dart';
import '../features/home/home_screen.dart';
import '../features/mentor/mentor_dashboard_screen.dart';
import '../features/profile/profile_screen.dart';
import '../features/progress/progress_screen.dart';
import '../features/tasks/tasks_screen.dart';

/// Bottom navigation. The tabs depend on the signed-in user's role.
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  int _index = 0;

  void _select(int index) => setState(() => _index = index);

  @override
  Widget build(BuildContext context) {
    final user = AuthService.instance.currentUser;
    if (user == null) return const SizedBox.shrink();
    final isMentor = user.role == UserRole.mentor;

    final List<Widget> pages = isMentor
        ? const [
            MentorDashboardScreen(),
            TasksScreen(),
            ProfileScreen(),
          ]
        : [
            HomeScreen(
              onOpenAssistant: () => _select(3),
              onOpenTasks: () => _select(1),
            ),
            const TasksScreen(),
            const ProgressScreen(),
            const AssistantScreen(),
            const ProfileScreen(),
          ];

    const profileTab = NavigationDestination(
      icon: Icon(Icons.person_outline),
      selectedIcon: Icon(Icons.person),
      label: 'Profile',
    );
    const tasksTab = NavigationDestination(
      icon: Icon(Icons.checklist_outlined),
      selectedIcon: Icon(Icons.checklist),
      label: 'Tasks',
    );

    final List<NavigationDestination> destinations = isMentor
        ? const [
            NavigationDestination(
              icon: Icon(Icons.dashboard_outlined),
              selectedIcon: Icon(Icons.dashboard),
              label: 'Dashboard',
            ),
            tasksTab,
            profileTab,
          ]
        : const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home),
              label: 'Home',
            ),
            tasksTab,
            NavigationDestination(
              icon: Icon(Icons.bar_chart_outlined),
              selectedIcon: Icon(Icons.bar_chart),
              label: 'Progress',
            ),
            NavigationDestination(
              icon: Icon(Icons.auto_awesome_outlined),
              selectedIcon: Icon(Icons.auto_awesome),
              label: 'Assistant',
            ),
            profileTab,
          ];

    return Scaffold(
      body: IndexedStack(index: _index, children: pages),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: _select,
        destinations: destinations,
      ),
    );
  }
}
