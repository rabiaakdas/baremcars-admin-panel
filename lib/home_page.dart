import 'package:baremcars_adminpaneli/views/offers/offers_page.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'views/dashboard/dashboard_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: Stack(
        children: [
          ///ALT ARKA PLAN
          Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFFDCE7FF),
                  Color(0xFF9FBFFF),
                  Color(0xFF3F6DFF),
                ],
              ),
            ),
          ),


          ClipPath(
            clipper: ResponsiveWaveClipper(),
            child: Container(
              height: size.height * 0.30,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Color(0xFF002BFF),
                    Color(0xFF003CFF),
                    Color(0xFF0052FF),
                  ],
                ),
              ),
            ),
          ),


          Positioned(
            bottom: -size.height * 0.15,
            right: -size.width * 0.25,
            child: Container(
              width: size.width * 1.2,
              height: size.width * 1.2,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(
                  colors: [
                    Colors.white.withOpacity(0.25),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),

          ///İÇERİK
          SafeArea(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  SizedBox(height: size.height * 0.01),

                  /// LOGO
                  Container(
                    margin: EdgeInsets.symmetric(horizontal: size.width * 0.15),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(25),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.25),
                          blurRadius: 30,
                          offset: const Offset(0, 18),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(25),
                      child: Container(
                        padding: EdgeInsets.symmetric(vertical: size.height * 0.015),
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Color(0xFFF1F4FA),
                              Color(0xFFE3F2FD),
                              Color(0xFFDCE4F2),
                            ],
                            stops: [0.0, 0.6, 1.0],
                          ),
                        ),
                        child: Stack(
                          children: [
                            Positioned.fill(
                              child: Transform.translate(
                                offset: const Offset(0, 15),
                                child: ClipPath(
                                  clipper: LogoWaveClipper(),
                                  child: Container(
                                    decoration: const BoxDecoration(
                                      gradient: LinearGradient(
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                        colors: [
                                          Color(0xFF002BFF),
                                          Color(0xFF003CFF),
                                          Color(0xFF0052FF),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            Center(
                              child: SvgPicture.asset(
                                "assets/logo.svg",
                                height: size.height * 0.05,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),

                  SizedBox(height: size.height * 0.09),

                  /// GRID
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: size.width * 0.02),
                    child: GridView.count(
                      crossAxisCount: 2,
                      mainAxisSpacing: size.height * 0.02,
                      crossAxisSpacing: size.width * 0.02,
                      childAspectRatio: 2.2,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      children: [

                        /// DASHBOARD
                        MenuCard(
                          Icons.grid_on,
                          "Dashboard",
                          const Color(0xFF00B8D4),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const DashboardPage(),
                              ),
                            );
                          },
                        ),

                        MenuCard(
                          Icons.description,
                          "Teklifler",
                          const Color(0xFFFF2E88),
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const OffersPage(),
                              ),
                            );
                          },
                        ),

                        MenuCard(
                          Icons.calculate,
                          "Muhasebe",
                          const Color(0xFFFF6D00),
                          onTap: () {},
                        ),

                        MenuCard(
                          Icons.local_shipping,
                          "Konsinye",
                          const Color(0xFFAA00FF),
                          onTap: () {},
                        ),

                        MenuCard(
                          Icons.fact_check,
                          "Eksper\nBilgileri",
                          const Color(0xFFFFC400),
                          onTap: () {},
                        ),

                        MenuCard(
                          Icons.star,
                          "Fırsat",
                          const Color(0xFF00C853),
                          onTap: () {},
                        ),
                      ],
                    ),
                  ),

                  SizedBox(height: size.height * 0.03),

                  /// RAPOR
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: size.width * 0.03),
                    child: Container(
                      height: 100,
                      clipBehavior: Clip.antiAlias,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            Color(0xFF002BFF),
                            Color(0xFF003CFF),
                            Color(0xFF004DFF),
                          ],
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.08),
                            blurRadius: 10,
                            offset: const Offset(0, 15),
                          ),
                        ],
                      ),
                      child: Stack(
                        children: [
                          Positioned(
                            bottom: -30,
                            right: -30,
                            child: Container(
                              width: 300,
                              height: 200,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(100),
                                gradient: RadialGradient(
                                  center: Alignment.bottomRight,
                                  radius: 1.1,
                                  colors: [
                                    const Color(0xFF6EC1FF).withOpacity(0.35),
                                    Colors.transparent,
                                  ],
                                ),
                              ),
                            ),
                          ),
                          const Positioned.fill(
                            child: IgnorePointer(
                              child: CustomPaint(
                                painter: ReportWaveLightPainter(),
                              ),
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: size.width * 0.05),
                            child: const Row(
                              children: [
                                Icon(Icons.bar_chart_rounded, color: Color(0xFFBFD9FF), size: 37),
                                SizedBox(width: 15),
                                Expanded(
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text("Rapor", style: TextStyle(color: Colors.white, fontSize: 27, fontWeight: FontWeight.bold)),
                                      Text("Detaylı raporları görüntüle", style: TextStyle(color: Colors.white70, fontSize: 16)),
                                    ],
                                  ),
                                ),
                                Icon(Icons.arrow_forward_ios_rounded, color: Colors.white, size: 27),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  SizedBox(height: size.height * 0.08),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class ResponsiveWaveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    final lineY = size.height * 0.65;
    final controlY = size.height * 0.50;

    path.lineTo(0, lineY);
    path.quadraticBezierTo(
        size.width / 2, controlY, size.width, lineY);
    path.lineTo(size.width, 0);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}


class LogoWaveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();

    path.moveTo(size.width * 0.25, size.height);
    path.cubicTo(
      size.width * 0.55,
      size.height * 0.85,
      size.width * 0.75,
      size.height * 0.65,
      size.width,
      size.height * 0.60,
    );

    path.lineTo(size.width, size.height);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}


class ReportWaveLightPainter extends CustomPainter {
  const ReportWaveLightPainter();

  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.translate(0, 20);

    final path = Path()
      ..moveTo(size.width * 0.05, size.height)
      ..cubicTo(
        size.width * 0.40,
        size.height * 0.95,
        size.width * 0.70,
        size.height * 0.72,
        size.width,
        size.height * 0.68,
      );

    final paint = Paint()
      ..color = Colors.white.withOpacity(0.75)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3.2
      ..maskFilter =
      const MaskFilter.blur(BlurStyle.normal, 6);

    canvas.drawPath(path, paint);
    canvas.restore();
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}

/// MENU CARD
class MenuCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color color;
  final VoidCallback onTap;

  const MenuCard(
      this.icon,
      this.title,
      this.color, {
        required this.onTap,
        super.key,
      });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(18),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 5,
              offset: const Offset(0, 15),
            ),
          ],
        ),
        child: Stack(
          children: [
            Positioned(
              left: 0,
              top: 0,
              bottom: 0,
              child: Container(
                width: 25,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      color.withOpacity(0.85),
                      color,
                    ],
                  ),
                  borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(15),
                    bottomLeft: Radius.circular(15),
                  ),
                ),
              ),
            ),
            Positioned.fill(
              child: Padding(
                padding: const EdgeInsets.only(left: 30, right: 12),
                child: Row(
                  children: [
                    Container(
                      width: 50,
                      height: 55,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            color,
                            color.withOpacity(0.7),
                          ],
                        ),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Center(
                        child: Icon(icon, size: 37, color: Colors.white),
                      ),
                    ),
                    const SizedBox(width: 3),
                    Expanded(
                      child: Text(
                        title,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Icon(Icons.arrow_forward_ios, size: 15, color: color),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}