import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/dashboard_provider.dart';
import '../dashboard/widgets/dashboard_filter_row.dart';
import '../dashboard/widgets/dashboard_stats_grid.dart';
import '../dashboard/widgets/dashboard_car_list.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<DashboardProvider>();

    return Scaffold(
      backgroundColor: const Color(0xffeef1f4),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0.5,
        title: const Text(
          "Anasayfa",
          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : const DashboardContent(),
    );
  }
}

class DashboardContent extends StatelessWidget {
  const DashboardContent({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: const [
          Text(
            "Anasayfa  /  İstatistikler",
            style: TextStyle(fontSize: 13, color: Colors.grey),
          ),
          SizedBox(height: 24),
          DashboardFilterRow(),
          SizedBox(height: 28),
          DashboardStatsGrid(),
          SizedBox(height: 5),
          DashboardCarList(),
        ],
      ),
    );
  }
}