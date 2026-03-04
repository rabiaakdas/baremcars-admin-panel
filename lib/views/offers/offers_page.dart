import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/offer_provider.dart';
import 'widgets/offer_card.dart';
import 'widgets/offer_filter_sheet.dart';

class OffersPage extends StatefulWidget {
  const OffersPage({super.key});

  @override
  State<OffersPage> createState() => _OffersPageState();
}

class _OffersPageState extends State<OffersPage> {

  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<OfferProvider>().fetchOffers();
    });
  }

  @override
  Widget build(BuildContext context) {

    final provider = context.watch<OfferProvider>();

    return Scaffold(
      backgroundColor: const Color(0xfff5f6fa),

      appBar: AppBar(
        title: const Text("Teklifler"),
      ),

      floatingActionButton: FloatingActionButton(
        child: const Icon(Icons.filter_alt),
        onPressed: () {
          showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            builder: (_) => const OfferFilterSheet(),
          );
        },
      ),

      body: provider.isLoading
          ? const Center(child: CircularProgressIndicator())
          : Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              onChanged: (value) {
                provider.search(value);
              },
              decoration: const InputDecoration(
                hintText: "Müşteri Ara",
                prefixIcon: Icon(Icons.search),
                border: OutlineInputBorder(),
              ),
            ),
          ),

          Expanded(
            child: ListView.builder(
              itemCount: provider.filteredOffers.length,
              itemBuilder: (context, index) {
                return OfferCard(
                  offer: provider.filteredOffers[index],
                );
              },
            ),
          )
        ],
      ),
    );
  }
}