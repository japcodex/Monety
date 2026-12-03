import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:monety/common/app_colors.dart';

class MyChart extends StatefulWidget {
  const MyChart({super.key});

  @override
  State<MyChart> createState() => _MyChartState();
}

class _MyChartState extends State<MyChart> {
  static const List<double> _values = [2, 3, 2, 4.5, 3.8, 1.5];
  static const List<String> _labels = ['Jul', 'Ago', 'Set', 'Out', 'Nov', 'Dez'];

  static const double _maxY = 5;

  int _selected = _values.length - 1;

  @override
  Widget build(BuildContext context) {
    return BarChart(
      mainBarData(),
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOutCubic,
    );
  }

  BarChartGroupData makeGroupData(int x, double y) {
    final isSelected = x == _selected;

    return BarChartGroupData(
      x: x,
      showingTooltipIndicators: isSelected ? [0] : [],
      barRods: [
        BarChartRodData(
          toY: y,
          width: 22,
          borderRadius: const BorderRadius.all(Radius.circular(8)),
          gradient: LinearGradient(
            begin: Alignment.bottomCenter,
            end: Alignment.topCenter,
            colors: isSelected
                ? [AppColors.deepSpace, AppColors.charcoalBlue]
                : [AppColors.inkBlack, AppColors.prussianBlue],
          ),
          backDrawRodData: BackgroundBarChartRodData(
            show: true,
            toY: _maxY,
            color: AppColors.white.withOpacity(0.06),
          ),
        ),
      ],
    );
  }

  List<BarChartGroupData> showingGroups() =>
      List.generate(_values.length, (i) => makeGroupData(i, _values[i]));

  BarChartData mainBarData() {
    return BarChartData(
      maxY: _maxY,
      minY: 0,
      alignment: BarChartAlignment.spaceAround,
      barGroups: showingGroups(),
      borderData: FlBorderData(show: false),
      gridData: FlGridData(
        show: true,
        drawVerticalLine: false,
        horizontalInterval: 1,
        getDrawingHorizontalLine: (value) => FlLine(
          color: AppColors.white.withOpacity(0.08),
          strokeWidth: 1,
          dashArray: [4, 4],
        ),
      ),
      titlesData: FlTitlesData(
        show: true,
        rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            reservedSize: 32,
            getTitlesWidget: bottomTitles,
          ),
        ),
        leftTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            reservedSize: 44,
            interval: 1,
            getTitlesWidget: leftTitles,
          ),
        ),
      ),
      barTouchData: BarTouchData(
        handleBuiltInTouches: false,
        touchCallback: (event, response) {
          final spot = response?.spot;
          if (spot == null || !event.isInterestedForInteractions) return;
          if (spot.touchedBarGroupIndex != _selected) {
            setState(() => _selected = spot.touchedBarGroupIndex);
          }
        },
        touchTooltipData: BarTouchTooltipData(
          getTooltipColor: (_) => AppColors.white,
          tooltipBorderRadius: BorderRadius.circular(10),
          tooltipPadding:
              const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
          tooltipMargin: 8,
          getTooltipItem: (group, groupIndex, rod, rodIndex) {
            return BarTooltipItem(
              'R\$ ${rod.toY.toStringAsFixed(1).replaceAll('.', ',')}K',
              const TextStyle(
                fontFamily: 'Nunito',
                fontSize: 13,
                fontWeight: FontWeight.w800,
                color: Color(0xFF111111),
              ),
            );
          },
        ),
      ),
    );
  }

  Widget bottomTitles(double value, TitleMeta meta) {
    final i = value.toInt();
    if (i < 0 || i >= _labels.length) return const SizedBox.shrink();

    final isSelected = i == _selected;

    return SideTitleWidget(
      meta: meta,
      space: 10,
      child: Text(
        _labels[i],
        style: TextStyle(
          fontFamily: 'Nunito',
          fontSize: 13,
          fontWeight: isSelected ? FontWeight.w800 : FontWeight.w600,
          color: isSelected
              ? AppColors.white
              : AppColors.white.withOpacity(0.5),
        ),
      ),
    );
  }

  Widget leftTitles(double value, TitleMeta meta) {
    // Esconde o 0 e qualquer valor fracionado
    if (value == 0 || value % 1 != 0) return const SizedBox.shrink();

    return SideTitleWidget(
      meta: meta,
      space: 8,
      child: Text(
        '${value.toInt()}K',
        style: TextStyle(
          fontFamily: 'Nunito',
          fontSize: 12,
          fontWeight: FontWeight.w600,
          color: AppColors.white.withOpacity(0.5),
        ),
      ),
    );
  }
}
