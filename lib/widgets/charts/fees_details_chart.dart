// lib/widgets/charts/fees_details_chart.dart
import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';

class FeesDetailsChart extends StatelessWidget {
  final double unPaidFees;
  final int partialPaidFees;
  final int fullPaidFees;

  const FeesDetailsChart({
    Key? key,
    required this.unPaidFees,
    required this.partialPaidFees,
    required this.fullPaidFees,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    double total = unPaidFees + partialPaidFees + fullPaidFees;
    
    List<BarChartGroupData> _buildBarGroups() {
      return [
        BarChartGroupData(
          x: 0,
          barRods: [
            BarChartRodData(
              toY: fullPaidFees.toDouble(),
              color: Colors.green,
              width: 40,
              borderRadius: BorderRadius.zero,
            ),
            BarChartRodData(
              toY: partialPaidFees.toDouble(),
              color: Colors.orange,
              width: 40,
              borderRadius: BorderRadius.zero,
              fromY: fullPaidFees.toDouble(),
            ),
            BarChartRodData(
              toY: unPaidFees,
              color: Colors.red,
              width: 40,
              borderRadius: BorderRadius.zero,
              fromY: fullPaidFees.toDouble() + partialPaidFees.toDouble(),
            ),
          ],
        ),
      ];
    }

    return Column(
      children: [
        SizedBox(
          height: 200,
          child: BarChart(
            BarChartData(
              alignment: BarChartAlignment.center,
              maxY: total,
              barTouchData: BarTouchData(
                enabled: true,
                touchTooltipData: BarTouchTooltipData(
                  tooltipBgColor: Colors.white,
                  getTooltipItem: (group, groupIndex, rod, rodIndex) {
                    String label = '';
                    Color color = Colors.black;
                    double value = rod.toY - (rod.fromY ?? 0);
                    
                    if (rodIndex == 0) {
                      label = 'Full Paid';
                      color = Colors.green;
                    } else if (rodIndex == 1) {
                      label = 'Partial Paid';
                      color = Colors.orange;
                    } else {
                      label = 'Unpaid';
                      color = Colors.red;
                    }
                    
                    return BarTooltipItem(
                      '$label: ${value.toInt()}',
                      TextStyle(color: color, fontWeight: FontWeight.bold),
                    );
                  },
                ),
              ),
              titlesData: FlTitlesData(
                show: true,
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    getTitlesWidget: (value, meta) {
                      return Padding(
                        padding: EdgeInsets.only(top: 8),
                        child: Text(
                          'Fee Status',
                          style: TextStyle(fontSize: 12),
                        ),
                      );
                    },
                  ),
                ),
                leftTitles: AxisTitles(
                  sideTitles: SideTitles(
                    showTitles: true,
                    getTitlesWidget: (value, meta) {
                      return Text(
                        value.toInt().toString(),
                        style: TextStyle(fontSize: 10),
                      );
                    },
                    reservedSize: 30,
                  ),
                ),
                topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
              ),
              gridData: FlGridData(
                show: true,
                drawVerticalLine: false,
                getDrawingHorizontalLine: (value) {
                  return FlLine(
                    color: Colors.grey[300]!,
                    strokeWidth: 1,
                    dashArray: [5, 5],
                  );
                },
              ),
              borderData: FlBorderData(show: false),
              barGroups: _buildBarGroups(),
            ),
          ),
        ),
        SizedBox(height: 20),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            _buildFeeStat('Unpaid', '\$${NumberFormat('#,##0').format(unPaidFees)}', Colors.red),
            _buildFeeStat('Partial', partialPaidFees.toString(), Colors.orange),
            _buildFeeStat('Full Paid', fullPaidFees.toString(), Colors.green),
          ],
        ),
      ],
    );
  }

  Widget _buildFeeStat(String label, String value, Color color) {
    return Column(
      children: [
        Container(
          width: 8,
          height: 8,
          decoration: BoxDecoration(
            color: color,
            shape: BoxShape.circle,
          ),
        ),
        SizedBox(height: 4),
        Text(
          value,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        Text(
          label,
          style: TextStyle(fontSize: 11, color: Colors.grey[600]),
        ),
      ],
    );
  }
}