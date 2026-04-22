// lib/widgets/charts/attendance_chart.dart
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class AttendanceChart extends StatelessWidget {
  final int present;
  final int absent;
  final int late;
  final int holiday;

  const AttendanceChart({
    Key? key,
    required this.present,
    required this.absent,
    required this.late,
    required this.holiday,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    int total = present + absent + late + holiday;
    
    List<PieChartSectionData> _buildSections() {
      return [
        PieChartSectionData(
          value: present.toDouble(),
          title: '${((present / total) * 100).toStringAsFixed(1)}%',
          color: Colors.green,
          radius: 60,
          titleStyle: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
          showTitle: true,
        ),
        PieChartSectionData(
          value: absent.toDouble(),
          title: '${((absent / total) * 100).toStringAsFixed(1)}%',
          color: Colors.red,
          radius: 60,
          titleStyle: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
          showTitle: true,
        ),
        PieChartSectionData(
          value: late.toDouble(),
          title: '${((late / total) * 100).toStringAsFixed(1)}%',
          color: Colors.orange,
          radius: 60,
          titleStyle: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
          showTitle: true,
        ),
        PieChartSectionData(
          value: holiday.toDouble(),
          title: '${((holiday / total) * 100).toStringAsFixed(1)}%',
          color: Colors.blue,
          radius: 60,
          titleStyle: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
          showTitle: true,
        ),
      ];
    }

    return Column(
      children: [
        SizedBox(
          height: 200,
          child: PieChart(
            PieChartData(
              sections: _buildSections(),
              centerSpaceRadius: 40,
              sectionsSpace: 2,
              pieTouchData: PieTouchData(
                touchCallback: (FlTouchEvent event, pieTouchResponse) {},
                enabled: true,
              ),
            ),
          ),
        ),
        SizedBox(height: 20),
        Wrap(
          spacing: 16,
          runSpacing: 8,
          alignment: WrapAlignment.center,
          children: [
            _buildLegend('Present', present, Colors.green),
            _buildLegend('Absent', absent, Colors.red),
            _buildLegend('Late', late, Colors.orange),
            _buildLegend('Holiday', holiday, Colors.blue),
          ],
        ),
      ],
    );
  }

  Widget _buildLegend(String label, int count, Color color) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 12,
          height: 12,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        SizedBox(width: 6),
        Text(
          '$label: $count',
          style: TextStyle(fontSize: 12, color: Colors.grey[700]),
        ),
      ],
    );
  }
}