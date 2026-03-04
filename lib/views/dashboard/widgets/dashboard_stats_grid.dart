import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../providers/dashboard_provider.dart';

class DashboardStatsGrid extends StatelessWidget {
  const DashboardStatsGrid({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<DashboardProvider>();

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: provider.stats.length,
      gridDelegate:
      const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 13,
        crossAxisSpacing: 13,
        mainAxisExtent: 130,
      ),
      itemBuilder: (context, index) {
        String key = provider.stats.keys.elementAt(index);
        int value = provider.stats[key]!;

        return Container(
          decoration: BoxDecoration(
            color: const Color(0xfff8fafc),
            borderRadius: BorderRadius.circular(3),
            border: Border.all(color: const Color(0xffe5e7eb)),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Padding(
                  padding:
                  const EdgeInsets.symmetric(horizontal: 18, vertical: 16),
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment.start,
                    children: [
                      Text(
                        key,
                        style: const TextStyle(
                          fontSize: 15,
                          color: Color(0xff6b7280),
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        value.toString(),
                        style: const TextStyle(
                          fontSize: 32,
                          fontWeight: FontWeight.w600,
                          color: Color(0xff374151),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              Container(
                height: 5,
                decoration: BoxDecoration(
                  color: _color(key),
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(12),
                    bottomRight: Radius.circular(12),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Color _color(String key) {
    if (key == "Gelen Teklifler") {
      return Colors.transparent;
    }
    if (key == "Atama Yapılmayanlar") {
      return Colors.transparent;
    }
    if (key == "Arandı") {
      return const Color(0xff8bc34a);
    }
    if (key == "Olumlu") {
      return const Color(0xff2196f3);
    }
    if (key == "Olumsuz") {
      return const Color(0xffd32f2f);
    }
    if (key == "Alındı") {
      return const Color(0xffffb300);
    }
    if (key == "Tekrar Aranacak") {
      return const Color(0xfff9a825);
    }
    if (key == "Paslama") {
      return const Color(0xff8bc34a);
    }
    if (key == "Toplam Araç (Ekspertiz)") {
      return const Color(0xff558b2f);
    }
    if (key == "Toplam Rapor (Ekspertiz)") {
      return const Color(0xff8bc34a);
    }
    return Colors.transparent;
  }
}