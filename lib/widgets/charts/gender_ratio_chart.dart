// lib/widgets/charts/gender_ratio_chart.dart
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class GenderRatioChart extends StatelessWidget {
  final double malePercentage;
  final double femalePercentage;

  const GenderRatioChart({
    Key? key,
    required this.malePercentage,
    required this.femalePercentage,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          height: 180,
          child: PieChart(
            PieChartData(
              sections: [
                PieChartSectionData(
                  value: malePercentage,
                  title: '${malePercentage.toStringAsFixed(1)}%',
                  color: Colors.blue,
                  radius: 60,
                  titleStyle: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  showTitle: true,
                ),
                PieChartSectionData(
                  value: femalePercentage,
                  title: '${femalePercentage.toStringAsFixed(1)}%',
                  color: Colors.pink,
                  radius: 60,
                  titleStyle: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                  showTitle: true,
                ),
              ],
              centerSpaceRadius: 40,
              sectionsSpace: 2,
              pieTouchData: PieTouchData(
                touchCallback: (FlTouchEvent event, pieTouchResponse) {},
              ),
            ),
          ),
        ),
        SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            _buildGenderLegend('Male', malePercentage, Colors.blue),
            SizedBox(width: 24),
            _buildGenderLegend('Female', femalePercentage, Colors.pink),
          ],
        ),
      ],
    );
  }

  Widget _buildGenderLegend(String label, double percentage, Color color) {
    return Row(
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
          '$label: ${percentage.toStringAsFixed(1)}%',
          style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500),
        ),
      ],
    );
  }
}