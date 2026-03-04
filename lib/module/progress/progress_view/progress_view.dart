import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';
import 'package:pblocker/components/app_text.dart';
import 'package:pblocker/components/custom_appbar.dart';
import 'package:pblocker/constant/app_color.dart';
import 'package:pblocker/constant/app_fonts.dart';
import 'package:pblocker/constant/app_spacing.dart';

class ProgressView extends StatelessWidget {
  const ProgressView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppbar(text: "Progress", centerTitle: false),
      body: Column(
        children: [
          Expanded(
            child: Padding(
              padding: AppSpacing.globalPadding,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      _buildStatCard("52", "potential time saved\nthis week"),
                      AppSpacing.width20,
                      _buildStatCard("29%", "improvement\nvs last week"),
                    ],
                  ),
                  AppSpacing.height20,
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      gradient: AppColor.primaryGradient,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AppText(text: "Goal streak", style: AppFontSize.size14W400(), color: AppColor.white),
                            AppSpacing.height05,
                            AppText(text: "10 days in a row", style: AppFontSize.size18W700(), color: AppColor.white),
                          ],
                        ),
                        Row(
                          children: List.generate(20, (index) {
                            bool isCompleted = index < 10;
                            return Padding(
                              padding: const EdgeInsets.symmetric(horizontal: 2.0),
                              child: Container(
                                width: 4,
                                height: 14,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(3),
                                  color: isCompleted ? AppColor.yellowE4B : AppColor.white,
                                ),
                              ),
                            );
                          }),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          WeeklyGraph(),
          SizedBox(height: 100),
        ],
      ),
    );
  }

  Widget _buildStatCard(String title, String subtitle) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: AppColor.grey8E8),
          boxShadow: [BoxShadow(color: Colors.black12.withOpacity(0.05), blurRadius: 8, offset: const Offset(0, 0))],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppText(
              text: title,
              style: TextStyle(fontSize: 50, fontWeight: FontWeight.bold, color: Colors.white),
            ),
            AppSpacing.height05,
            AppText(text: subtitle, style: AppFontSize.size14W400(), color: AppColor.black),
          ],
        ),
      ),
    );
  }
}

class WeeklyGraph extends StatelessWidget {
  const WeeklyGraph({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 220,
      child: LineChart(
        LineChartData(
          minX: 0,
          maxX: 6,
          minY: 0,
          maxY: 10,
          titlesData: FlTitlesData(
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (value, _) {
                  const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
                  if (value.toInt() < 0 || value.toInt() > 6) return const SizedBox();
                  return Padding(
                    padding: const EdgeInsets.only(top: 8),
                    child: Text(days[value.toInt()], style: const TextStyle(fontSize: 12, color: Colors.black54)),
                  );
                },
              ),
            ),
            leftTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
            rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
            topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
          ),
          gridData: FlGridData(show: false),
          borderData: FlBorderData(show: false),

          /// 🟣 Line Chart Styling
          lineBarsData: [
            LineChartBarData(
              spots: const [
                FlSpot(0, 4),
                FlSpot(1, 2),
                FlSpot(2, 6),
                FlSpot(3, 5),
                FlSpot(4, 8),
                FlSpot(5, 6),
                FlSpot(6, 9),
              ],
              isCurved: true,
              color: const Color(0xFF6A11CB),
              barWidth: 4,
              dotData: FlDotData(show: false),

              /// 🟢 Gradient fill under line
              belowBarData: BarAreaData(
                show: true,
                gradient: const LinearGradient(
                  colors: [Color(0xFF6A11CB), Color(0xFFBFD3FF)],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
