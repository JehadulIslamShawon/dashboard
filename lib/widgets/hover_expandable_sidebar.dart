// lib/widgets/hover_expandable_sidebar.dart
import 'package:flutter/material.dart';

class HoverExpandableSidebar extends StatefulWidget {
  final int selectedIndex;
  final Function(int) onItemSelected;
  // final bool isExpanded;
  final bool isLocked;


  const HoverExpandableSidebar({
    Key? key,
    required this.selectedIndex,
    required this.onItemSelected,  required this.isLocked,
  }) : super(key: key);

  @override
  _HoverExpandableSidebarState createState() => _HoverExpandableSidebarState();
}

class _HoverExpandableSidebarState extends State<HoverExpandableSidebar> {
  bool _isHovered = false;
  // bool _isExpanded = false;
  // double _sidebarWidth = 80; // Collapsed width (icons only)
  final double _expandedWidth = 280;
  


  // double get _sidebarWidth => widget.isExpanded ? _expandedWidth : 80;
  // bool get _isExpanded => widget.isExpanded;

  bool get _isExpanded => _isHovered || widget.isLocked;

double get _sidebarWidth => _isExpanded ? _expandedWidth : 95;


  // Track which top-level menus are expanded
  final Map<int, bool> _expandedGroups = {};

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => _handleHover(true),
      onExit: (_) => _handleHover(false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
        width: _sidebarWidth,
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(2, 0),
            ),
          ],
        ),
        child: Column(
          children: [
            _buildLogo(),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    _buildNavItem(
                      index: 0,
                      icon: Icons.dashboard,
                      title: 'Dashboard',
                    ),
                    _buildGroupItem(
                      index: 1,
                      icon: Icons.school,
                      title: 'Academic Management',
                      children: [
                        _buildGroupChild(
                          icon: Icons.menu_book,
                          title: 'Academics',
                          subChildren: [
                            'Medium', 'Section', 'Subject', 'Semester', 'Stream', 'Shift', 'Class'
                          ],
                        ),
                        _buildGroupChild(
                          icon: Icons.people,
                          title: 'Students',
                          subChildren: [
                            'Admission', 'Student Details', 'Bulk Upload', 'Guardian',
                            'Roll Number', 'Promote Students'
                          ],
                        ),
                        _buildGroupChild(
                          icon: Icons.person,
                          title: 'Teacher',
                          subChildren: ['Manage Teacher', 'Bulk Upload'],
                        ),
                      ],
                    ),
                    _buildGroupItem(
                      index: 2,
                      icon: Icons.calendar_today,
                      title: 'Academic Calendar',
                      children: [
                        _buildGroupChild(
                          icon: Icons.schedule,
                          title: 'Timetable',
                          subChildren: ['Create Timetable', 'Teacher Timetable'],
                        ),
                        _buildGroupChild(
                          icon: Icons.check_circle,
                          title: 'Attendance',
                          subChildren: ['View Attendance', 'Month Wise'],
                        ),
                        _buildSimpleChild(
                          icon: Icons.beach_access,
                          title: 'Holiday List',
                        ),
                      ],
                    ),
                    _buildGroupItem(
                      index: 3,
                      icon: Icons.assignment,
                      title: 'Exam & Performance',
                      children: [
                        _buildGroupChild(
                          icon: Icons.task,
                          title: 'Assignment',
                          subChildren: ['Assignment Submission'],
                        ),
                        _buildGroupChild(
                          icon: Icons.book,
                          title: 'Offline Exam',
                          subChildren: ['Manage Exam', 'Timetable', 'Track Marks', 'Exam Result', 'Exam Grade'],
                        ),
                        _buildGroupChild(
                          icon: Icons.computer,
                          title: 'Online Exam',
                          subChildren: ['Manage Online Exam', 'Manage Questions', 'Bulk Questions'],
                        ),
                      ],
                    ),
                    _buildGroupItem(
                      index: 4,
                      icon: Icons.message,
                      title: 'Communication & Media',
                      children: [
                        _buildGroupChild(
                          icon: Icons.menu_book,
                          title: 'Student Diary',
                          subChildren: ['Diary Category', 'Manage Diaries'],
                        ),
                        _buildSimpleChild(
                          icon: Icons.notifications,
                          title: 'Notification',
                        ),
                        _buildSimpleChild(
                          icon: Icons.campaign,
                          title: 'Announcement',
                        ),
                      ],
                    ),
                    _buildNavItem(
                      index: 5,
                      icon: Icons.attach_money,
                      title: 'Institutional Finance',
                    ),
                    _buildNavItem(
                      index: 6,
                      icon: Icons.bus_alert,
                      title: 'Transportation Module',
                    ),
                    _buildNavItem(
                      index: 7,
                      icon: Icons.credit_card,
                      title: 'Subscription & Plans',
                    ),
                    _buildNavItem(
                      index: 8,
                      icon: Icons.settings,
                      title: 'Settings',
                    ),
                  ],
                ),
              ),
            ),
            _buildUserSection(),
          ],
        ),
      ),
    );
  }

  void _handleHover(bool isHovering) {
    setState(() {
      _isHovered = isHovering;
      // _isExpanded = isHovering;
      // _sidebarWidth = isHovering ? _expandedWidth : 80;
    });
  }

  Widget _buildLogo() {
    return Container(
      height: 70,
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        children: [
          Icon(Icons.school, size: 32, color: Color(0xFF22577A)),
          if (_isExpanded) ...[
            SizedBox(width: 12),
            Expanded(
              child: Text(
                'Crestwood\nAcademy',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                  color: Color(0xFF22577A),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildNavItem({
    required int index,
    required IconData icon,
    required String title,
  }) {
    final isSelected = widget.selectedIndex == index;
    
    return InkWell(
      onTap: () => widget.onItemSelected(index),
      child: Container(
        height: 48,
        margin: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        decoration: BoxDecoration(
          color: isSelected ? Color(0xFF22577A).withOpacity(0.1) : null,
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            SizedBox(width: 12),
            Icon(
              icon,
              size: 20,
              color: isSelected ? Color(0xFF22577A) : Colors.grey[600],
            ),
            if (_isExpanded) ...[
              SizedBox(width: 16),
              Expanded(
                child: Text(
                  title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                    color: isSelected ? Color(0xFF22577A) : Colors.grey[800],
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildGroupItem({
    required int index,
    required IconData icon,
    required String title,
    required List<Widget> children,
  }) {
    final isExpanded = _expandedGroups[index] ?? false;
    
    return Column(
      children: [
        InkWell(
          onTap: () {
            if (_isExpanded) {
              setState(() {
                _expandedGroups[index] = !isExpanded;
              });
            }
          },
          child: Container(
            height: 48,
            margin: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            child: Row(
              children: [
                SizedBox(width: 12),
                Icon(icon, size: 20, color: Colors.grey[600]),
                if (_isExpanded) ...[
                  SizedBox(width: 16),
                  Expanded(
                    child: Text(
                      title,
                      style: TextStyle(fontSize: 14, color: Colors.grey[800]),
                    ),
                  ),
                  Icon(
                    isExpanded ? Icons.expand_less : Icons.expand_more,
                    size: 20,
                    color: Colors.grey[600],
                  ),
                ],
              ],
            ),
          ),
        ),
        if (_isExpanded && isExpanded)
          Padding(
            padding: EdgeInsets.only(left: 48),
            child: Column(
              children: children,
            ),
          ),
      ],
    );
  }

  Widget _buildGroupChild({
    required IconData icon,
    required String title,
    required List<String> subChildren,
  }) {
    bool _isSubExpanded = false;
    
    return StatefulBuilder(
      builder: (context, setState) {
        return Column(
          children: [
            InkWell(
              onTap: () => setState(() => _isSubExpanded = !_isSubExpanded),
              child: Container(
                height: 40,
                padding: EdgeInsets.symmetric(horizontal: 12),
                child: Row(
                  children: [
                    Icon(icon, size: 16, color: Colors.grey[500]),
                    SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        title,
                        style: TextStyle(fontSize: 13, color: Colors.grey[700]),
                      ),
                    ),
                    Icon(
                      _isSubExpanded ? Icons.expand_less : Icons.expand_more,
                      size: 16,
                      color: Colors.grey[500],
                    ),
                  ],
                ),
              ),
            ),
            if (_isSubExpanded)
              Padding(
                padding: EdgeInsets.only(left: 28),
                child: Column(
                  children: subChildren.map((child) => Container(
                    height: 36,
                    padding: EdgeInsets.symmetric(horizontal: 12),
                    child: Row(
                      children: [
                        Icon(Icons.circle, size: 6, color: Colors.grey[400]),
                        SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            child,
                            style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                          ),
                        ),
                      ],
                    ),
                  )).toList(),
                ),
              ),
          ],
        );
      },
    );
  }

  Widget _buildSimpleChild({
    required IconData icon,
    required String title,
  }) {
    return InkWell(
      onTap: () {},
      child: Container(
        height: 40,
        padding: EdgeInsets.symmetric(horizontal: 12),
        child: Row(
          children: [
            Icon(icon, size: 16, color: Colors.grey[500]),
            SizedBox(width: 12),
            Expanded(
              child: Text(
                title,
                style: TextStyle(fontSize: 13, color: Colors.grey[700]),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildUserSection() {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: Colors.grey[200]!)),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 20,
            backgroundColor: Color(0xFF22577A),
            child: Text('A', style: TextStyle(color: Colors.white)),
          ),
          if (_isExpanded) ...[
            SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Alex', style: TextStyle(fontWeight: FontWeight.w500)),
                  Text('School Admin', style: TextStyle(fontSize: 11, color: Colors.grey[600])),
                ],
              ),
            ),
            Icon(Icons.logout, size: 18, color: Colors.grey[600]),
          ],
        ],
      ),
    );
  }
}