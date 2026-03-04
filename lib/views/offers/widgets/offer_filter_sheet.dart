import 'package:flutter/material.dart';

class OfferFilterSheet extends StatelessWidget {

  const OfferFilterSheet({super.key});

  @override
  Widget build(BuildContext context) {

    return Padding(
      padding: const EdgeInsets.all(16),

      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [

          const Text(
            "Filtreler",
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 20),

          TextField(
            decoration: InputDecoration(
              labelText: "Müşteri Adı",
              border: OutlineInputBorder(),
            ),
          ),

          const SizedBox(height: 10),

          DropdownButtonFormField(
            items: const [

              DropdownMenuItem(
                value: "olumlu",
                child: Text("Olumlu"),
              ),

              DropdownMenuItem(
                value: "olumsuz",
                child: Text("Olumsuz"),
              ),

            ],

            onChanged: (value) {},

            decoration: const InputDecoration(
              labelText: "Durum",
              border: OutlineInputBorder(),
            ),
          ),

          const SizedBox(height: 20),

          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              child: const Text("Filtrele"),
            ),
          )
        ],
      ),
    );
  }
}