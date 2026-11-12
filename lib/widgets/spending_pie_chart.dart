import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

import '../models/category_summary.dart';
import 'circle_image_badge.dart';

class SpendingPieChart extends StatefulWidget {
  const SpendingPieChart({super.key, required this.categories});

  final List<CategorySummary> categories;

  @override
  State<SpendingPieChart> createState() => _SpendingPieChartState();
}

class _SpendingPieChartState extends State<SpendingPieChart> {
  int touchedIndex = 0;

  @override
  Widget build(BuildContext context) {
    return AspectRatio(
      aspectRatio: 1.2,
      child: PieChart(
        PieChartData(
          pieTouchData: PieTouchData(
            touchCallback: (FlTouchEvent event, pieTouchResponse) {
              setState(() {
                if (!event.isInterestedForInteractions ||
                    pieTouchResponse == null ||
                    pieTouchResponse.touchedSection == null) {
                  touchedIndex = -1;
                  return;
                }
                touchedIndex =
                    pieTouchResponse.touchedSection!.touchedSectionIndex;
              });
            },
          ),
          borderData: FlBorderData(show: false),
          sectionsSpace: 0,
          centerSpaceRadius: 15,
          sections: _showingSections(),
        ),
        duration: const Duration(milliseconds: 150),
        curve: Curves.linear,
      ),
    );
  }

  List<PieChartSectionData> _showingSections() {
    final total = widget.categories.fold<double>(0, (sum, c) => sum + c.amount);

    if (total == 0) {
      return [
        PieChartSectionData(
          color: Colors.blueGrey.shade200,
          value: 1,
          title: 'No Data',
          radius: 100,
        ),
      ];
    }

    return List.generate(widget.categories.length, (i) {
      final category = widget.categories[i];
      final isTouched = i == touchedIndex;
      final percentage = (category.amount / total) * 100;

      return PieChartSectionData(
        color: category.color,
        value: category.amount,
        title: '${percentage.toStringAsFixed(0)}%',
        radius: isTouched ? 110.0 : 100.0,
        titleStyle: TextStyle(
          fontSize: isTouched ? 20.0 : 16.0,
          fontWeight: FontWeight.bold,
          color: Colors.black,
          shadows: const [Shadow(color: Colors.grey, blurRadius: 2)],
        ),
        badgeWidget: CircleImageBadge(
          imageAsset: category.imagePath,
          size: 55.0,
          borderColor: Colors.black,
        ),
        badgePositionPercentageOffset: .99,
      );
    });
  }
}
