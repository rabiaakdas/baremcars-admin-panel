import 'package:flutter/material.dart';
import '../../../models/offer_model.dart';

class OfferCard extends StatelessWidget {
  final OfferModel offer;

  const OfferCard({super.key, required this.offer});

  /// Badge widget
  Widget badge(String text, Color bg, Color textColor) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 8,
        vertical: 4,
      ),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        text,
        style: TextStyle(
          color: textColor,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  /// DURUM
  Widget statusBadge() {
    switch (offer.status) {
      case "Olumlu":
        return badge("Olumlu", Colors.blue, Colors.white);

      case "Olumsuz":
        return badge("Olumsuz", Colors.red, Colors.white);

      case "Arandı":
        return badge("Arandı", const Color(0xff8BC34A), Colors.white);

      default:
        return badge(offer.status, Colors.grey, Colors.white);
    }
  }

  /// TALEP
  Widget requestBadge() {
    if (offer.request.contains("Acil")) {
      return badge("Acil satmak istiyorum", Colors.red, Colors.white);
    }

    if (offer.request.contains("Değerleme")) {
      return badge(
        "Sadece Araç Değerleme",
        const Color(0xff8BC34A),
        Colors.white,
      );
    }

    return badge("Satmak istiyorum", Colors.blue, Colors.white);
  }

  /// LİDER
  Widget leaderBadge() {
    return badge("Lidere iletildi", Colors.orange, Colors.black);
  }

  /// RANDEVU
  Widget appointmentBadge() {
    if (offer.appointment.contains("İsteniyor")) {
      return badge("İsteniyor", const Color(0xff8BC34A), Colors.white);
    }

    return const Text("-");
  }

  /// KAYNAK İKON
  Widget sourceIcon() {
    final bool isGoogle = offer.source.toLowerCase() == "google";

    final Color color =
    isGoogle ? const Color(0xff8BC34A) : const Color(0xff2196F3);

    return SizedBox(
      width: 22,
      height: 22,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.circular(4),
        ),
        child: Center(
          child: isGoogle
              ? const Text(
            "G",
            style: TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          )
              : const Icon(
            Icons.facebook,
            size: 14,
            color: Colors.white,
          ),
        ),
      ),
    );
  }

  /// AĞIR HASAR
  Widget damageBadge() {
    if (offer.heavyDamage == "Var") {
      return badge("Var", Colors.red, Colors.white);
    }

    return const Text("-");
  }


  Widget infoRow2(
      String title1, Widget value1, String title2, Widget value2) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [

          Expanded(
            child: Row(
              children: [
                Text(
                  "$title1: ",
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
                Expanded(child: value1),
              ],
            ),
          ),

          const SizedBox(width: 25),

          Expanded(
            child: Row(
              children: [
                Text(
                  "$title2: ",
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
                Expanded(child: value2),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {

    return Container(
      margin: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 8,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            blurRadius: 10,
            offset: const Offset(0, 4),
            color: Colors.black.withOpacity(.05),
          )
        ],
      ),

      child: Theme(
        data: Theme.of(context).copyWith(
          dividerColor: Colors.transparent,
        ),

        child: ExpansionTile(

          shape: const Border(),
          collapsedShape: const Border(),

          tilePadding: const EdgeInsets.symmetric(
            horizontal: 16,
            vertical: 10,
          ),

          childrenPadding: const EdgeInsets.fromLTRB(
            16,
            0,
            16,
            16,
          ),

          /// BAŞLIK
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [

              Expanded(
                child: Text(
                  offer.customerName,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              statusBadge(),
            ],
          ),

          /// ALT BİLGİLER
          subtitle: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              const SizedBox(height: 6),

              Row(
                children: [
                  const Icon(Icons.phone, size: 16),
                  const SizedBox(width: 6),
                  Text(offer.phone),
                ],
              ),

              const SizedBox(height: 4),

              Row(
                children: [
                  const Icon(Icons.directions_car, size: 16),
                  const SizedBox(width: 6),
                  Text("${offer.brand} ${offer.model}"),
                ],
              ),

              const SizedBox(height: 4),

              Row(
                children: [
                  const Icon(Icons.attach_money, size: 16),
                  const SizedBox(width: 6),
                  Text(
                    "${offer.price} ₺",
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ),

          /// DETAY
          children: [

            const Divider(thickness: 0.5),

            infoRow2(
              "ID",
              Text(offer.id.toString()),
              "Tarih",
              Text(offer.date),
            ),

            infoRow2(
              "Kaynak",
              sourceIcon(),
              "Ağır Hasar",
              damageBadge(),
            ),

            infoRow2(
              "Temsilci",
              Text(offer.representative),
              "Şube",
              Text(offer.branch),
            ),

            infoRow2(
              "Son Atayan",
              Text(offer.lastAssigned),
              "Lider",
              leaderBadge(),
            ),

            infoRow2(
              "Randevu",
              appointmentBadge(),
              "Talep",
              requestBadge(),
            ),

            infoRow2(
              "Takas",
              Text(offer.tradeIn),
              "Ekspertiz",
              Text(offer.appraisal),
            ),

            const SizedBox(height: 12),

            Align(
              alignment: Alignment.centerRight,
              child: ElevatedButton(
                onPressed: () {},
                child: const Text("Detay"),
              ),
            ),
          ],
        ),
      ),
    );
  }
}