import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../providers/dashboard_provider.dart';

class DashboardCarList extends StatelessWidget {
  const DashboardCarList({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<DashboardProvider>();

    return Container(
      width: double.infinity,

      padding: const EdgeInsets.symmetric(horizontal: 3),
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(3),
          border: Border.all(color: const Color(0xFFE5E7EB)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// 🔹 HEADER
            Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: 20, vertical: 18),
              child: const Text(
                "Alınan Arabalar",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF374151),
                ),
              ),
            ),

            const Divider(height: 1, color: Color(0xFFE5E7EB)),

            /// 🔹 TABLE
            Padding(
              padding: const EdgeInsets.all(20),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: DataTable(
                  columnSpacing: 40,
                  headingRowHeight: 48,
                  dataRowHeight: 52,
                  headingRowColor:
                  MaterialStateProperty.all(
                      const Color(0xFFF9FAFB)),
                  columns: const [
                    DataColumn(label: Text("Tarih")),
                    DataColumn(label: Text("Personel")),
                    DataColumn(label: Text("Kaynak")),
                    DataColumn(label: Text("Marka")),
                    DataColumn(label: Text("Plaka")),
                  ],
                  rows: List.generate(
                    provider.cars.length,
                        (index) {
                      final car = provider.cars[index];

                      return DataRow(
                        color:
                        MaterialStateProperty.resolveWith<Color?>(
                              (states) => index.isEven
                              ? Colors.white
                              : const Color(0xFFF9FAFB),
                        ),
                        cells: [
                          DataCell(Text(car.formattedDate)),
                          DataCell(Text(car.personel)),
                          DataCell(_sourceBadge(car.kaynak)),
                          DataCell(Text(car.marka)),
                          DataCell(Text(car.plaka)),
                        ],
                      );
                    },
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _sourceBadge(String kaynak) {
    final bool isGoogle =
        kaynak.toLowerCase() == "google" || kaynak == "G";

    final Color color = isGoogle
        ? const Color(0xFFA3BE4C)
        : const Color(0xFF2D9CDB);

    return Container(
      width: 32,
      height: 28,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(6),
      ),
      child: isGoogle
          ? const Text(
        "G",
        style: TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
          fontSize: 14,
        ),
      )
          : const Icon(
        Icons.facebook,
        color: Colors.white,
        size: 16,
      ),
    );
  }
}