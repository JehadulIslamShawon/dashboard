// lib/providers/dashboard_provider.dart
import 'package:flutter/material.dart';
import 'package:testdashboard/model/dashboard_data.dart';

class DashboardProvider extends ChangeNotifier {
  DashboardData? _dashboardData;
  bool _isLoading = false;
  String? _error;
  String? _selectedClass = '1 English';
  String? _selectedSessionYear = '2024-2025';

  DashboardData? get dashboardData => _dashboardData;
  bool get isLoading => _isLoading;
  String? get error => _error;
  String? get selectedClass => _selectedClass;
  String? get selectedSessionYear => _selectedSessionYear;

  void setSelectedClass(String className) {
    _selectedClass = className;
    notifyListeners();
    fetchDashboardData(); // Refresh data with new class
  }

  void setSelectedSessionYear(String year) {
    _selectedSessionYear = year;
    notifyListeners();
    fetchDashboardData(); // Refresh data with new session year
  }

  Future<void> fetchDashboardData() async {
    _isLoading = true;
    _error = null;
    notifyListeners();

    try {
      // Simulate API call with mock data
      await Future.delayed(Duration(milliseconds: 800));
      
      // Mock data - Replace with actual API call
      _dashboardData = _getMockDashboardData();
      
      // Uncomment this when you have a real API
      // final response = await http.get(
      //   Uri.parse('https://your-api.com/api/dashboard'),
      //   headers: {
      //     'Authorization': 'Bearer $token',
      //     'Content-Type': 'application/json',
      //   },
      // );
      //
      // if (response.statusCode == 200) {
      //   final jsonData = json.decode(response.body);
      //   _dashboardData = DashboardData.fromJson(jsonData);
      // } else {
      //   _error = 'Failed to load dashboard data';
      // }
      
      notifyListeners();
    } catch (e) {
      _error = e.toString();
      notifyListeners();
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  // Mock data method - Replace with actual API call
  DashboardData _getMockDashboardData() {
    return DashboardData(
      totalTeachers: 10,
      totalStudents: 486,
      totalGuardians: 358,
      totalClasses: 17,
      totalStreams: 4,
      expenseData: {
        'January': 2500.00,
        'February': 3200.00,
        'March': 2800.00,
        'April': 4100.00,
        'May': 3800.00,
        'June': 3500.00,
        'July': 4200.00,
        'August': 3900.00,
        'September': 3600.00,
        'October': 4400.00,
        'November': 4100.00,
        'December': 3800.00,
      },
      leaves: [
        Leave(title: 'Summer Vacation', date: '2024-06-01', status: 'Upcoming'),
        Leave(title: 'Teacher Training Day', date: '2024-05-15', status: 'Today'),
        Leave(title: 'Eid ul-Fitr', date: '2024-05-20', status: 'Upcoming'),
        Leave(title: 'Independence Day', date: '2024-08-15', status: 'Upcoming'),
        Leave(title: 'Winter Break', date: '2024-12-25', status: 'Upcoming'),
      ],
      attendanceData: AttendanceData(
        present: 420,
        absent: 45,
        late: 15,
        holiday: 6,
      ),
      announcements: [
        Announcement(
          id: 1,
          title: 'Parent-Teacher Meeting',
          description: 'Annual parent-teacher meeting scheduled for June 10th, 2024. All parents are requested to attend.',
          date: '2024-05-10',
        ),
        Announcement(
          id: 2,
          title: 'Sports Day',
          description: 'Annual sports day celebration on May 25th. Events include athletics, team sports, and fun activities.',
          date: '2024-05-05',
        ),
        Announcement(
          id: 3,
          title: 'Exam Schedule',
          description: 'Final term exams starting from June 15th. Detailed schedule will be shared soon.',
          date: '2024-05-01',
        ),
        Announcement(
          id: 4,
          title: 'School Closed',
          description: 'School remains closed on May 20th on account of Eid celebration.',
          date: '2024-04-28',
        ),
      ],
      examResults: [
        ExamResult(
          examName: 'Mid-Term',
          className: '10th Grade',
          passPercentage: 92.5,
          averageMarks: 78.3,
        ),
        ExamResult(
          examName: 'Final Term',
          className: '10th Grade',
          passPercentage: 89.2,
          averageMarks: 75.8,
        ),
        ExamResult(
          examName: 'Mid-Term',
          className: '9th Grade',
          passPercentage: 88.5,
          averageMarks: 74.2,
        ),
        ExamResult(
          examName: 'Final Term',
          className: '9th Grade',
          passPercentage: 85.0,
          averageMarks: 71.5,
        ),
      ],
      feesData: FeesData(
        unPaidFees: 34500.00,
        partialPaidFees: 3,
        fullPaidFees: 8,
      ),
      birthdays: [
        Birthday(name: 'John Doe', role: 'Student', date: 'May 15'),
        Birthday(name: 'Sarah Smith', role: 'Teacher', date: 'May 18'),
        Birthday(name: 'Mike Johnson', role: 'Student', date: 'May 20'),
        Birthday(name: 'Emily Brown', role: 'Student', date: 'May 22'),
        Birthday(name: 'Dr. Williams', role: 'Staff', date: 'May 25'),
      ],
      genderRatio: GenderRatio(
        malePercentage: 74.9,
        femalePercentage: 25.1,
      ),
    );
  }

  // Refresh dashboard data
  Future<void> refreshDashboard() async {
    await fetchDashboardData();
  }

  // Method to update attendance filter
  Future<void> updateAttendanceFilter(String className) async {
    setSelectedClass(className);
  }

  // Method to update expense filter
  Future<void> updateExpenseFilter(String sessionYear) async {
    setSelectedSessionYear(sessionYear);
  }
}