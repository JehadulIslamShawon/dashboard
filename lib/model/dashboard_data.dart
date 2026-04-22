// lib/models/dashboard_models.dart
class DashboardData {
  final int totalTeachers;
  final int totalStudents;
  final int totalGuardians;
  final int totalClasses;
  final int totalStreams;
  final Map<String, double> expenseData;
  final List<Leave> leaves;
  final AttendanceData attendanceData;
  final List<Announcement> announcements;
  final List<ExamResult> examResults;
  final FeesData feesData;
  final List<Birthday> birthdays;
  final GenderRatio genderRatio;

  DashboardData({
    required this.totalTeachers,
    required this.totalStudents,
    required this.totalGuardians,
    required this.totalClasses,
    required this.totalStreams,
    required this.expenseData,
    required this.leaves,
    required this.attendanceData,
    required this.announcements,
    required this.examResults,
    required this.feesData,
    required this.birthdays,
    required this.genderRatio,
  });

  factory DashboardData.fromJson(Map<String, dynamic> json) {
    return DashboardData(
      totalTeachers: json['total_teachers'] ?? 0,
      totalStudents: json['total_students'] ?? 0,
      totalGuardians: json['total_guardians'] ?? 0,
      totalClasses: json['total_classes'] ?? 0,
      totalStreams: json['total_streams'] ?? 0,
      expenseData: Map<String, double>.from(json['expense_data'] ?? {}),
      leaves: (json['leaves'] as List? ?? [])
          .map((e) => Leave.fromJson(e))
          .toList(),
      attendanceData: AttendanceData.fromJson(json['attendance_data'] ?? {}),
      announcements: (json['announcements'] as List? ?? [])
          .map((e) => Announcement.fromJson(e))
          .toList(),
      examResults: (json['exam_results'] as List? ?? [])
          .map((e) => ExamResult.fromJson(e))
          .toList(),
      feesData: FeesData.fromJson(json['fees_data'] ?? {}),
      birthdays: (json['birthdays'] as List? ?? [])
          .map((e) => Birthday.fromJson(e))
          .toList(),
      genderRatio: GenderRatio.fromJson(json['gender_ratio'] ?? {}),
    );
  }
}

class Leave {
  final String title;
  final String date;
  final String status;

  Leave({
    required this.title,
    required this.date,
    required this.status,
  });

  factory Leave.fromJson(Map<String, dynamic> json) {
    return Leave(
      title: json['title'] ?? '',
      date: json['date'] ?? '',
      status: json['status'] ?? '',
    );
  }
}

class AttendanceData {
  final int present;
  final int absent;
  final int late;
  final int holiday;

  AttendanceData({
    required this.present,
    required this.absent,
    required this.late,
    required this.holiday,
  });

  factory AttendanceData.fromJson(Map<String, dynamic> json) {
    return AttendanceData(
      present: json['present'] ?? 0,
      absent: json['absent'] ?? 0,
      late: json['late'] ?? 0,
      holiday: json['holiday'] ?? 0,
    );
  }
}

class Announcement {
  final int id;
  final String title;
  final String description;
  final String? date;

  Announcement({
    required this.id,
    required this.title,
    required this.description,
    this.date,
  });

  factory Announcement.fromJson(Map<String, dynamic> json) {
    return Announcement(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      date: json['date'],
    );
  }
}

class ExamResult {
  final String examName;
  final String className;
  final double passPercentage;
  final double averageMarks;

  ExamResult({
    required this.examName,
    required this.className,
    required this.passPercentage,
    required this.averageMarks,
  });

  factory ExamResult.fromJson(Map<String, dynamic> json) {
    return ExamResult(
      examName: json['exam_name'] ?? '',
      className: json['class_name'] ?? '',
      passPercentage: (json['pass_percentage'] ?? 0).toDouble(),
      averageMarks: (json['average_marks'] ?? 0).toDouble(),
    );
  }
}

class FeesData {
  final double unPaidFees;
  final int partialPaidFees;
  final int fullPaidFees;

  FeesData({
    required this.unPaidFees,
    required this.partialPaidFees,
    required this.fullPaidFees,
  });

  factory FeesData.fromJson(Map<String, dynamic> json) {
    return FeesData(
      unPaidFees: (json['unpaid_fees'] ?? 0).toDouble(),
      partialPaidFees: json['partial_paid_fees'] ?? 0,
      fullPaidFees: json['full_paid_fees'] ?? 0,
    );
  }
}

class Birthday {
  final String name;
  final String role;
  final String date;

  Birthday({
    required this.name,
    required this.role,
    required this.date,
  });

  factory Birthday.fromJson(Map<String, dynamic> json) {
    return Birthday(
      name: json['name'] ?? '',
      role: json['role'] ?? '',
      date: json['date'] ?? '',
    );
  }
}

class GenderRatio {
  final double malePercentage;
  final double femalePercentage;

  GenderRatio({
    required this.malePercentage,
    required this.femalePercentage,
  });

  factory GenderRatio.fromJson(Map<String, dynamic> json) {
    return GenderRatio(
      malePercentage: (json['male_percentage'] ?? 0).toDouble(),
      femalePercentage: (json['female_percentage'] ?? 0).toDouble(),
    );
  }
}