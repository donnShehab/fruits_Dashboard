import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:fruit_dashboard/feature/dashboard/views/widgets/stat_card.dart';

class BuildStatsArea extends StatelessWidget {
  const BuildStatsArea({
    super.key,
    required this.productsRef,
    required this.ordersRef,
  });

  final CollectionReference productsRef;
  final CollectionReference ordersRef;

  @override
  Widget build(BuildContext context) {
    return FutureBuilder(
      future: Future.wait([productsRef.get(), ordersRef.get()]),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Padding(
            padding: EdgeInsets.symmetric(vertical: 40),
            child: Center(child: CircularProgressIndicator()),
          );
        }

        final productsSnapshot = snapshot.data![0] as QuerySnapshot;
        final ordersSnapshot = snapshot.data![1] as QuerySnapshot;

        final totalProducts = productsSnapshot.docs.length;
        final totalOrders = ordersSnapshot.docs.length;

        int pendingOrders = 0;
        double revenue = 0;

        for (final doc in ordersSnapshot.docs) {
          final data = doc.data() as Map<String, dynamic>;
          final status = data['status'];
          final totalPrice = data['totalPrice'];

          if (status == 'pending') {
            pendingOrders++;
          }

          if (totalPrice != null) {
            revenue += (totalPrice as num).toDouble();
          }
        }

        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            mainAxisSpacing: 12,
            crossAxisSpacing: 12,
            childAspectRatio: 1.15,
            children: [
              StatCard(
                icon: Icons.inventory_2_rounded,
                title: 'Total Products',
                value: '$totalProducts',
                color: const Color(0xFFF57C00),
                bgColor: const Color(0xFFFFF3E6),
              ),
              StatCard(
                icon: Icons.receipt_long_rounded,
                title: 'Total Orders',
                value: '$totalOrders',
                color: const Color(0xFF4A90E2),
                bgColor: const Color(0xFFEAF2FD),
              ),
              StatCard(
                icon: Icons.pending_actions_rounded,
                title: 'Pending Orders',
                value: '$pendingOrders',
                color: const Color(0xFFFF9800),
                bgColor: const Color(0xFFFFF4E5),
              ),
              StatCard(
                icon: Icons.attach_money_rounded,
                title: 'Revenue',
                value: '\$${revenue.toStringAsFixed(2)}',
                color: const Color(0xFF34A853),
                bgColor: const Color(0xFFEAF7EE),
              ),
            ],
          ),
        );
      },
    );
  }
}
