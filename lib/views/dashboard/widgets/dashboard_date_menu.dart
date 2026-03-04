import 'package:flutter/material.dart';
import '../../../providers/dashboard_provider.dart';

class DashboardDateMenu extends StatelessWidget {
  final DashboardProvider provider;
  final VoidCallback onClose;

  const DashboardDateMenu({
    super.key,
    required this.provider,
    required this.onClose,
  });

  @override
  Widget build(BuildContext context) {
    final items = [
      "Bugün",
      "Dün",
      "Son 7 gün",
      "Son 30 gün",
      "Bu ay",
      "Geçen ay",
      "Özel Tarih",
    ];

    return Material(
      color: Colors.transparent,
      child: Container(
        margin: const EdgeInsets.only(top: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.15),
              blurRadius: 20,
              offset: const Offset(0, 8),
            )
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: items.map((item) {
            final selected =
                provider.selectedDateLabel == item;

            return InkWell(
              onTap: () {
                provider.changeDateFilter(item);
                onClose();
              },
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                    vertical: 12, horizontal: 16),
                color: selected
                    ? const Color(0xff1976d2)
                    : Colors.transparent,
                child: Text(
                  item,
                  style: TextStyle(
                    color: selected
                        ? Colors.white
                        : const Color(0xff374151),
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ),
    );
  }
}