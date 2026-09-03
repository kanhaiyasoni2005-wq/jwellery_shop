import 'package:flutter/material.dart';
import 'package:jwellery_shop/features/api_fatch/domain/metal_provider.dart';
import 'package:provider/provider.dart';

class MetalScreen extends StatefulWidget {
  const MetalScreen({super.key});

  @override
  State<MetalScreen> createState() => _MetalScreenState();
}

class _MetalScreenState extends State<MetalScreen> {
  @override
  void initState() {
    super.initState();

    Future.microtask(() {
      context.read<MetalProvider>().fetchMetalPrices();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Today's Metal Rates",
        ),
      ),

      body: Consumer<MetalProvider>(
        builder: (
          context,
          provider,
          child,
        ) {
          // Loading
          if (provider.isLoading) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          // Error
          if (provider.error != null) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.error_outline,
                    size: 50,
                  ),

                  const SizedBox(height: 10),

                  Text(
                    provider.error!,
                    textAlign: TextAlign.center,
                  ),

                  const SizedBox(height: 20),

                  ElevatedButton(
                    onPressed: () {
                      provider.fetchMetalPrices();
                    },
                    child: const Text("Retry"),
                  ),
                ],
              ),
            );
          }

          // Rates
          return RefreshIndicator(
            onRefresh: provider.fetchMetalPrices,

            child: ListView(
              padding: const EdgeInsets.all(16),

              children: [
                const Text(
                  "Gold",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 15),

                _RateCard(
                  title: "24K Gold",
                  price: provider.gold24k,
                  icon: Icons.circle,
                ),

                _RateCard(
                  title: "22K Gold",
                  price: provider.gold22k,
                  icon: Icons.circle,
                ),

                _RateCard(
                  title: "18K Gold",
                  price: provider.gold18k,
                  icon: Icons.circle,
                ),

                const SizedBox(height: 25),

                const Text(
                  "Silver",
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const SizedBox(height: 15),

                _RateCard(
                  title: "Silver",
                  price: provider.silver,
                  icon: Icons.circle,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _RateCard extends StatelessWidget {
  final String title;
  final double? price;
  final IconData icon;

  const _RateCard({
    required this.title,
    required this.price,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),

      child: Padding(
        padding: const EdgeInsets.all(18),

        child: Row(
          children: [
            Icon(
              icon,
              size: 30,
            ),

            const SizedBox(width: 15),

            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),

            Text(
              price == null
                  ? "₹--"
                  : "₹${price!.toStringAsFixed(2)}/g",

              style: const TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }
}