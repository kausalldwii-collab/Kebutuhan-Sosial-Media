import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../widgets/balance_card.dart';
import '../widgets/menu_item.dart';
import '../widgets/pricelist_item.dart';

class HomeScreen extends ConsumerStatefulWidget {
  const HomeScreen({super.key});

  @override
  ConsumerState<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends ConsumerState<HomeScreen> {
  Widget _buildPricelist() {
    final pricelists = [
      {
        'platform': 'TikTok',
        'service': 'Followers',
        'price': 'Rp 15.000/1000',
        'icon': Icons.music_note,
        'color': Colors.black
      },
      {
        'platform': 'Instagram',
        'service': 'Followers HQ',
        'price': 'Rp 20.000/1000',
        'icon': Icons.camera_alt,
        'color': Colors.pink
      },
      {
        'platform': 'YouTube',
        'service': 'Subscribers',
        'price': 'Rp 50.000/1000',
        'icon': Icons.play_circle_fill,
        'color': Colors.red
      },
      {
        'platform': 'Shopee',
        'service': 'Likes',
        'price': 'Rp 10.000/1000',
        'icon': Icons.shopping_bag,
        'color': Colors.orange
      },
      {
        'platform': 'Facebook',
        'service': 'Page Likes',
        'price': 'Rp 25.000/1000',
        'icon': Icons.facebook,
        'color': Colors.blue
      },
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 5,
        crossAxisSpacing: 8,
        mainAxisSpacing: 8,
        childAspectRatio: 1.0,
      ),
      itemCount: pricelists.length,
      itemBuilder: (context, index) {
        final item = pricelists[index];
        return PricelistItem(
          platform: item['platform'] as String,
          service: item['service'] as String,
          price: item['price'] as String,
          icon: item['icon'] as IconData,
          color: item['color'] as Color,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    // Format mata uang
    final currencyFormatter = NumberFormat.currency(
      locale: 'id_ID',
      symbol: 'Rp ',
      decimalDigits: 0,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text('Dashboard', textAlign: TextAlign.center),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications),
            onPressed: () {
              // Aksi untuk notifikasi
            },
          )
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Selamat berbelanja di Kebsos by Kausal!',
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.black87,
                  ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Pilih sesuai kebutuhan dan selamat menjadi seleb dadakan, enjoyy!!',
              style: TextStyle(color: Colors.grey, fontSize: 16),
            ),
            const SizedBox(height: 24),

            // Kartu Saldo (dari widget terpisah)
            BalanceCard(
              balance: currencyFormatter.format(1250000), // Saldo (dummy)
            ),

            const SizedBox(height: 24),

            // Pricelist
            Text(
              'Pricelist',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 16),
            _buildPricelist(),

            const SizedBox(height: 24),

            Text(
              'Menu Cepat',
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            const SizedBox(height: 16),

            // Grid Menu
            GridView.count(
              crossAxisCount: 4,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: const [
                MenuItem(
                  icon: Icons.add_shopping_cart,
                  label: 'Pesan Baru',
                  color: Colors.blue,
                ),
                MenuItem(
                  icon: Icons.list_alt,
                  label: 'Riwayat',
                  color: Colors.green,
                ),
                MenuItem(
                  icon: Icons.payment,
                  label: 'Deposit',
                  color: Colors.orange,
                ),
                MenuItem(
                  icon: Icons.support_agent,
                  label: 'Support',
                  color: Colors.red,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
