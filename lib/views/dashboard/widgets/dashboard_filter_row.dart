import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../providers/dashboard_provider.dart';

class DashboardFilterRow extends StatefulWidget {
  const DashboardFilterRow({super.key});

  @override
  State<DashboardFilterRow> createState() => _DashboardFilterRowState();
}

class _DashboardFilterRowState extends State<DashboardFilterRow> {
  OverlayEntry? _overlayEntry;
  final GlobalKey _dateKey = GlobalKey();

  void _showDateMenu(DashboardProvider provider) {
    final overlayState = Overlay.of(context, rootOverlay: true);
    if (overlayState == null) return;

    final dateContext = _dateKey.currentContext;
    if (dateContext == null) return;

    final RenderBox button = dateContext.findRenderObject() as RenderBox;

    final RenderBox overlay =
        overlayState.context.findRenderObject() as RenderBox;

    final Offset position = button.localToGlobal(
      Offset.zero,
      ancestor: overlay,
    );

    const double menuWidth = 230;

    final double left = position.dx + button.size.width - menuWidth;

    final double top = position.dy + button.size.height + 6;

    _overlayEntry = OverlayEntry(
      builder: (_) => Stack(
        children: [

          Positioned.fill(
            child: GestureDetector(
              onTap: () => _overlayEntry?.remove(),
              child: Container(color: Colors.transparent),
            ),
          ),

          Positioned(
            left: left,
            top: top,
            width: menuWidth,
            child: _DateMenu(
              provider: provider,
              onClose: () => _overlayEntry?.remove(),
            ),
          ),
        ],
      ),
    );

    overlayState.insert(_overlayEntry!);
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<DashboardProvider>();

    return Row(
      children: [
        /// ŞUBE DROPDOW
        Expanded(
          child: LayoutBuilder(
            builder: (context, constraints) {
              return DropdownMenu<String>(
                width: constraints.maxWidth,
                enableSearch: true,
                menuHeight: 150,
                initialSelection: provider.selectedBranch.isEmpty
                    ? null
                    : provider.selectedBranch,
                hintText: "Şube Seçiniz",

                menuStyle: MenuStyle(
                  backgroundColor: MaterialStatePropertyAll(Colors.white),
                  surfaceTintColor: MaterialStatePropertyAll(Colors.transparent),
                ),


                inputDecorationTheme: InputDecorationTheme(
                  filled: true,
                  fillColor: Colors.white,
                  contentPadding: const EdgeInsets.symmetric(
                      horizontal: 12, vertical: 12),

                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(6),
                    borderSide:
                    const BorderSide(color: Color(0xffdcdcdc)),
                  ),

                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(6),
                    borderSide:
                    const BorderSide(color: Color(0xff2563eb)),
                  ),
                ),

                dropdownMenuEntries: const [
                  DropdownMenuEntry(value: "", label: "Şube Seçiniz"),
                  DropdownMenuEntry(value: "İstanbul", label: "İstanbul"),
                ],

                onSelected: (val) {
                  provider.changeBranch(val ?? "");
                },
              );
            },
          ),
        ),

        const SizedBox(width: 14),

        /// TARİH SEÇİCİ
        GestureDetector(
          key: _dateKey,
          onTap: () => _showDateMenu(provider),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: const Color(0xffe5e7eb)),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Row(
              children: [
                Text(
                  provider.formattedRange,
                  style: const TextStyle(fontWeight: FontWeight.w500),
                ),
                const SizedBox(width: 8),
                const Icon(Icons.calendar_today, size: 16),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

/// DATE MENU
class _DateMenu extends StatelessWidget {
  final DashboardProvider provider;
  final VoidCallback onClose;

  const _DateMenu({required this.provider, required this.onClose});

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
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.15),
                  blurRadius: 20,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: items.map((item) {
                final selected = provider.selectedDateLabel == item;

                return InkWell(
                  onTap: () {
                    provider.changeDateFilter(item);
                    onClose();
                  },
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      vertical: 12,
                      horizontal: 16,
                    ),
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

          /// Üçgen ok
          Positioned(
            top: 0,
            right: 20,
            child: CustomPaint(
              size: const Size(20, 10),
              painter: TrianglePainter(Colors.white),
            ),
          ),
        ],
      ),
    );
  }
}

/// ÜÇGEN PAINTER
class TrianglePainter extends CustomPainter {
  final Color color;

  TrianglePainter(this.color);

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..isAntiAlias = true;

    final path = Path()
      ..moveTo(0, size.height)
      ..lineTo(size.width / 2, 0)
      ..lineTo(size.width, size.height)
      ..close();

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
