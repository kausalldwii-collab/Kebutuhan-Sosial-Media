import 'package:flutter/material.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key});

  // Data dummy
  final List<Map<String, String>> orders = const [
    {'service': 'Instagram Followers HQ', 'status': 'Completed', 'date': '10 Nov 2025'},
    {'service': 'TikTok Likes', 'status': 'Processing', 'date': '09 Nov 2025'},
    {'service': 'YouTube Subscribers', 'status': 'Canceled', 'date': '08 Nov 2025'},
    {'service': 'Facebook Page Likes', 'status': 'Completed', 'date': '07 Nov 2025'},
  ];

  Color _getStatusColor(String status) {
    switch (status) {
      case 'Completed':
        return Colors.green;
      case 'Processing':
        return Colors.orange;
      case 'Canceled':
        return Colors.red;
      default:
        return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Riwayat Pesanan'),
      ),
      body: ListView.builder(
        itemCount: orders.length,
        itemBuilder: (context, index) {
          final order = orders[index];
          return Card(
            margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            child: ListTile(
              title: Text(order['service']!, style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text(order['date']!),
              trailing: Text(
                order['status']!,
                style: TextStyle(
                  color: _getStatusColor(order['status']!),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}