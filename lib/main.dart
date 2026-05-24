import 'package:flutter/material.dart';

/// ALL SCREENS IMPORT
import 'Onboarding_Approval_Screen.dart';
import 'overview_screen.dart';
import 'project_Document_Screen.dart';
import 'Project_Timeline_Screen.dart';
import 'ProjectDashboardScreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MainBottomNavigationScreen(),
    );
  }
}

/// =====================================================
/// MAIN BOTTOM NAVIGATION SCREEN
/// =====================================================

class MainBottomNavigationScreen extends StatefulWidget {
  const MainBottomNavigationScreen({super.key});

  @override
  State<MainBottomNavigationScreen> createState() =>
      _MainBottomNavigationScreenState();
}

class _MainBottomNavigationScreenState
    extends State<MainBottomNavigationScreen> {

  int selectedIndex = 0;

  /// ALL 5 SCREENS
  final List<Widget> screens = [

    /// 1
    const OverviewScreen(),

    /// 2
    const ProjectDashboardScreen(),

    /// 3
    const ProjectTimelineScreen(),

    /// 4
    const ProjectDocumentsScreen(),

    /// 5
    const ProjectOnboardingApprovalScreen(),
  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(

      /// BODY
      body: IndexedStack(
        index: selectedIndex,
        children: screens,
      ),

      /// BOTTOM NAVIGATION
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: Colors.white,

          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(.06),
              blurRadius: 20,
              offset: const Offset(0, -4),
            ),
          ],
        ),

        child: SafeArea(
          child: BottomNavigationBar(
            currentIndex: selectedIndex,

            onTap: (index) {
              setState(() {
                selectedIndex = index;
              });
            },

            type: BottomNavigationBarType.fixed,

            backgroundColor: Colors.white,

            elevation: 0,

            selectedItemColor: const Color(0xFF2563EB),
            unselectedItemColor: const Color(0xFF94A3B8),

            selectedLabelStyle: const TextStyle(
              fontWeight: FontWeight.w700,
              fontSize: 11,
            ),

            unselectedLabelStyle: const TextStyle(
              fontWeight: FontWeight.w500,
              fontSize: 10,
            ),

            items: const [

              /// OVERVIEW
              BottomNavigationBarItem(
                icon: Icon(Icons.home_outlined),
                activeIcon: Icon(Icons.home),
                label: "Overview",
              ),

              /// DASHBOARD
              BottomNavigationBarItem(
                icon: Icon(Icons.dashboard_outlined),
                activeIcon: Icon(Icons.dashboard),
                label: "Dashboard",
              ),

              /// TIMELINE
              BottomNavigationBarItem(
                icon: Icon(Icons.timeline_outlined),
                activeIcon: Icon(Icons.timeline),
                label: "Timeline",
              ),

              /// DOCUMENTS
              BottomNavigationBarItem(
                icon: Icon(Icons.folder_open_outlined),
                activeIcon: Icon(Icons.folder_open),
                label: "Documents",
              ),

              /// APPROVALS
              BottomNavigationBarItem(
                icon: Icon(Icons.fact_check_outlined),
                activeIcon: Icon(Icons.fact_check),
                label: "Approvals",
              ),
            ],
          ),
        ),
      ),
    );
  }
}