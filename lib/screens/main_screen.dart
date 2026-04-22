import 'package:flutter/material.dart';
import 'package:testdashboard/screens/dashboard_screen.dart';
import 'package:testdashboard/widgets/hover_expandable_sidebar.dart';

class MainScreeen extends StatefulWidget {
  const MainScreeen({super.key});

  @override
  State<MainScreeen> createState() => _MainScreeenState();
}

class _MainScreeenState extends State<MainScreeen> {
  int _selectedIndex = 0;
  bool _isSidebarExpanded = false;
  bool _isSidebarLocked = false;


//   void toggleSidebar() {
//   setState(() {
//     _isSidebarExpanded = !_isSidebarExpanded;
//   });
// }
  void toggleSidebar() {
  setState(() {
    _isSidebarLocked = !_isSidebarLocked;
  });
}

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body:Row(
        children: [
          HoverExpandableSidebar(
            selectedIndex: _selectedIndex,
            isLocked: _isSidebarLocked,
            onItemSelected: (index) {
              setState(() {
                _selectedIndex = index;
              });
            },
          ),
          // Text("Main Screen"),
          Expanded(child: DashboardScreen(onMenuPressed: toggleSidebar, )),
        ],
      ),
    );
  }
}
