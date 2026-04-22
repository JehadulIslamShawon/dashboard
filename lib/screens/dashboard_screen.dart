import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:testdashboard/providers/auth_provider.dart';
import 'package:testdashboard/providers/dashboard_provider.dart';
import 'package:testdashboard/screens/dashboard_home_screen.dart';
import 'package:testdashboard/screens/placeholer_screen.dart';

class DashboardScreen extends StatefulWidget {
   final VoidCallback onMenuPressed;
   DashboardScreen({required this.onMenuPressed});
  @override
  _DashboardScreenState createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  int _selectedIndex = 0;
  
  final List<Widget> _screens = [
    DashboardHomeScreen(),
    StudentsScreen(),
    TeachersScreen(),
    FeesScreen(),
    ReportsScreen(),
    SettingsScreen(),
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<DashboardProvider>(context, listen: false).fetchDashboardData();
    });
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);
    
    return Scaffold(
      key: _scaffoldKey,
      appBar: AppBar(
        title: Row(
          children: [
          IconButton(
            icon: Icon(Icons.menu, color: Color(0xFF22577A)),
            onPressed: widget.onMenuPressed, // ✅ simple & clean
          ),
            // Icon(Icons.school, color: Color(0xFF22577A)),
            SizedBox(width: 12),
            Text("Sukher Thikana PSEI School"),
          ],
        ),
        actions: [
          // Cache Clear Button
          Container(
            margin: EdgeInsets.symmetric(horizontal: 8),
            child: ElevatedButton(
              onPressed: () {
                // Clear cache logic
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(content: Text('Cache cleared successfully')),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.grey[200],
                foregroundColor: Color(0xFF22577A),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text('Cache Clear'),
            ),
          ),
          // Session Year Selector
          Container(
            margin: EdgeInsets.symmetric(horizontal: 8),
            child: DropdownButton<String>(
              value: '2024-2025',
              items: ['2024-2025', '2025-2026'].map((year) {
                return DropdownMenuItem(value: year, child: Text(year));
              }).toList(),
              onChanged: (value) {},
              underline: SizedBox(),
            ),
          ),
          // Language Selector
          IconButton(
            icon: Icon(Icons.language),
            onPressed: () {
              _showLanguageDialog();
            },
          ),
          // Profile Menu
          PopupMenuButton(
            icon: CircleAvatar(
              backgroundColor: Color(0xFF22577A),
              child: Text(
                authProvider.userName?.substring(0, 1).toUpperCase() ?? 'A',
                style: TextStyle(color: Colors.white),
              ),
            ),
            itemBuilder: (context) => [
              PopupMenuItem(
                child: ListTile(
                  leading: Icon(Icons.person),
                  title: Text('Profile'),
                  onTap: () {
                    Navigator.pop(context);
                    // Navigate to profile
                  },
                ),
              ),
              PopupMenuItem(
                child: ListTile(
                  leading: Icon(Icons.lock),
                  title: Text('Change Password'),
                  onTap: () {
                    Navigator.pop(context);
                    // Navigate to change password
                  },
                ),
              ),
              PopupMenuItem(
                child: ListTile(
                  leading: Icon(Icons.logout),
                  title: Text('Sign Out'),
                  onTap: () {
                    Navigator.pop(context);
                    authProvider.logout();
                    Navigator.pushReplacementNamed(context, '/login');
                  },
                ),
              ),
            ],
          ),
        ],
      ),
      drawer:
      //  _buildDrawer(authProvider),
      null,
      body: _screens[_selectedIndex],
    );
  }

  // Widget _buildDrawer(AuthProvider authProvider) {
  //   return Drawer(
  //     child: Column(
  //       children: [
  //         Container(
  //           height: 160,
  //           decoration: BoxDecoration(
  //             color: Color(0xFF22577A),
  //           ),
  //           child: Center(
  //             child: Column(
  //               mainAxisAlignment: MainAxisAlignment.center,
  //               children: [
  //                 CircleAvatar(
  //                   radius: 40,
  //                   backgroundColor: Colors.white,
  //                   child: Icon(
  //                     Icons.school,
  //                     size: 50,
  //                     color: Color(0xFF22577A),
  //                   ),
  //                 ),
  //                 SizedBox(height: 8),
  //                 Text(
  //                   authProvider.schoolName ?? 'School Name',
  //                   style: TextStyle(
  //                     color: Colors.white,
  //                     fontWeight: FontWeight.bold,
  //                   ),
  //                 ),
  //                 Text(
  //                   authProvider.userName ?? 'Admin',
  //                   style: TextStyle(color: Colors.white70, fontSize: 12),
  //                 ),
  //               ],
  //             ),
  //           ),
  //         ),
  //         Expanded(
  //           child: ListView(
  //             padding: EdgeInsets.zero,
  //             children: [
  //               _buildDrawerItem(Icons.dashboard, 'Dashboard', 0),
  //               _buildDrawerGroup(
  //                 Icons.school,
  //                 'Academic Management',
  //                 [
  //                   'Academics',
  //                   'Students',
  //                   'Teacher',
  //                 ],
  //                 [
  //                   Icons.menu_book,
  //                   Icons.people,
  //                   Icons.person,
  //                 ],
  //               ),
  //               _buildDrawerGroup(
  //                 Icons.calendar_today,
  //                 'Academic Calendar',
  //                 [
  //                   'Timetable',
  //                   'Attendance',
  //                   'Holiday List',
  //                 ],
  //                 [
  //                   Icons.schedule,
  //                   Icons.check_circle,
  //                   Icons.beach_access,
  //                 ],
  //               ),
  //               _buildDrawerGroup(
  //                 Icons.assignment,
  //                 'Exam & Performance',
  //                 [
  //                   'Assignment',
  //                   'Offline Exam',
  //                   'Online Exam',
  //                 ],
  //                 [
  //                   Icons.task,
  //                   Icons.book,
  //                   Icons.computer,
  //                 ],
  //               ),
  //               _buildDrawerGroup(
  //                 Icons.message,
  //                 'Communication & Media',
  //                 [
  //                   'Student Diary',
  //                   'Notification',
  //                   'Announcement',
  //                   'Gallery',
  //                 ],
  //                 [
  //                   Icons.menu_book,
  //                   Icons.notifications,
  //                   Icons.campaign,
  //                   Icons.photo_library,
  //                 ],
  //               ),
  //               _buildDrawerGroup(
  //                 Icons.attach_money,
  //                 'Institutional Finance',
  //                 [
  //                   'Fees',
  //                   'Expense',
  //                   'Payroll',
  //                 ],
  //                 [
  //                   Icons.payment,
  //                   Icons.money_off,
  //                   Icons.credit_card,
  //                 ],
  //               ),
  //               _buildDrawerItem(Icons.bus_alert, 'Transportation Module', -1),
  //               _buildDrawerItem(Icons.credit_card, 'Subscription & Plans', -1),
  //               _buildDrawerItem(Icons.settings, 'Settings', -1),
  //             ],
  //           ),
  //         ),
  //       ],
  //     ),
  //   );
  // }

  // Widget _buildDrawerItem(IconData icon, String title, int index) {
  //   return ListTile(
  //     leading: Icon(icon, color: Color(0xFF22577A)),
  //     title: Text(title),
  //     selected: _selectedIndex == index,
  //     selectedTileColor: Color(0xFF22577A).withOpacity(0.1),
  //     onTap: () {
  //       if (index >= 0) {
  //         setState(() => _selectedIndex = index);
  //       }
  //       Navigator.pop(context);
  //     },
  //   );
  // }

  // Widget _buildDrawerGroup(IconData icon, String title, List<String> children, List<IconData> childrenIcons) {
  //   return ExpansionTile(
  //     leading: Icon(icon, color: Color(0xFF22577A)),
  //     title: Text(title),
  //     children: children.asMap().entries.map((entry) {
  //       return ListTile(
  //         leading: Icon(childrenIcons[entry.key], size: 20),
  //         title: Text(entry.value),
  //         onTap: () {
  //           Navigator.pop(context);
  //         },
  //       );
  //     }).toList(),
  //   );
  // }

  void _showLanguageDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Select Language'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(title: Text('English'), onTap: () => Navigator.pop(context)),
            ListTile(title: Text('French'), onTap: () => Navigator.pop(context)),
            ListTile(title: Text('German'), onTap: () => Navigator.pop(context)),
            ListTile(title: Text('Spanish'), onTap: () => Navigator.pop(context)),
          ],
        ),
      ),
    );
  }
}