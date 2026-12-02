
import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:monety/common/app_colors.dart';

class MyChart extends StatefulWidget {
  const MyChart({super.key});

  @override
  State<MyChart> createState() => _MyChartState();
}

class _MyChartState extends State<MyChart> {
  @override
  Widget build(BuildContext context) {
    return BarChart(mainBarData());
  }

  BarChartData mainBarData() {
    return BarChartData(
      titlesData: FlTitlesData(
        show: true,
        rightTitles: AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
        topTitles: AxisTitles(
          sideTitles: SideTitles(showTitles: false),
        ),
        bottomTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: true,
            reservedSize: 38,
            getTitlesWidget: getTiles,
          ),
        ),
        leftTitles: AxisTitles(
          sideTitles: SideTitles(
            showTitles: false,
          ),
        ),
      ),
    );
  }

  Widget getTiles(double value, TitleMeta meta) {
    const style = TextStyle(
      fontFamily: 'Nunito',
      fontSize: 18,
      fontWeight: FontWeight.w800,
      color: AppColors.white,
    );

    String text;

    switch (value.toInt()) {
      case 0:
        text = '01';
        break;
      case 1:
        text = '02';
        break;
      case 2:
        text = '03';
        break;
      case 3:
        text = '04';
        break;
      case 4:
        text = '05';
        break;
      case 5:
        text = '06';
        break;
      default:
        return const SizedBox.shrink();
    }

    return SideTitleWidget(
      axisSide: meta.axisSide,
      child: Text(text, style: style),
    );
  }

  Widget leftTitles(double value, TitleMeta meta) {
    const style = TextStyle(
      fontFamily: 'Nunito',
      fontSize: 18,
      fontWeight: FontWeight.w800,
      color: AppColors.white,
    );

    String text;

    if (value == 0) {
      text = 'R\$ 1K';
    } else if (value == 2) {
      text = 'R\$ 2K';
    } else if (value == 3) {
      text = 'R\$ 3K';
    } else if (value == 4) {
      text = 'R\$ 4K';
    } else if (value == 5) {
      text = 'R\$ 5K';
    } else {
      return const SizedBox.shrink();
    }

    return SideTitleWidget(
      axisSide: meta.axisSide,
      space: 0,
      child: Text(text, style: style),
    );
  }
}
