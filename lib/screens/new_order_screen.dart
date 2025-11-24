import 'package:flutter/material.dart';

class NewOrderScreen extends StatefulWidget {
  const NewOrderScreen({super.key});

  @override
  State<NewOrderScreen> createState() => _NewOrderScreenState();
}

class _NewOrderScreenState extends State<NewOrderScreen> {
  String? _selectedCategory = 'Instagram';
  String? _selectedService = 'Followers HQ';
  double _totalPrice = 0.0;
  final TextEditingController _quantityController = TextEditingController();

  // Data dummy
  final List<String> categories = [
    'Instagram',
    'TikTok',
    'YouTube',
    'Facebook'
  ];
  final Map<String, List<String>> services = {
    'Instagram': ['Followers HQ', 'Likes Real', 'Views Indonesia'],
    'TikTok': ['Followers', 'Likes', 'Views'],
    'YouTube': ['Subscribers', 'Views', 'Likes'],
    'Facebook': ['Page Likes', 'Post Likes'],
  };

  void _calculatePrice() {
    // Logika kalkulasi harga (dummy)
    double quantity = double.tryParse(_quantityController.text) ?? 0;
    double pricePerThousand = 15000; // Harga dummy per 1000
    setState(() {
      _totalPrice = (quantity / 1000) * pricePerThousand;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pesanan Baru'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Dropdown Kategori
              DropdownButtonFormField<String>(
                value: _selectedCategory,
                decoration: const InputDecoration(labelText: 'Kategori'),
                items: categories.map((String category) {
                  return DropdownMenuItem<String>(
                    value: category,
                    child: Text(category),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  setState(() {
                    _selectedCategory = newValue;
                    _selectedService = null; // Reset layanan
                  });
                },
              ),
              const SizedBox(height: 16),

              // Dropdown Layanan
              DropdownButtonFormField<String>(
                value: _selectedService,
                decoration: const InputDecoration(labelText: 'Layanan'),
                items: (_selectedCategory != null
                        ? services[_selectedCategory!] ?? <String>[]
                        : <String>[])
                    .map<DropdownMenuItem<String>>((String service) {
                  return DropdownMenuItem<String>(
                    value: service,
                    child: Text(service),
                  );
                }).toList(),
                onChanged: (String? newValue) {
                  setState(() {
                    _selectedService = newValue;
                  });
                },
              ),
              const SizedBox(height: 16),

              // Form Link/Target
              TextFormField(
                decoration: const InputDecoration(
                  labelText: 'Link/Target',
                  prefixIcon: Icon(Icons.link),
                ),
              ),
              const SizedBox(height: 16),

              // Form Jumlah
              TextFormField(
                controller: _quantityController,
                decoration: const InputDecoration(
                  labelText: 'Jumlah',
                  prefixIcon: Icon(Icons.format_list_numbered),
                ),
                keyboardType: TextInputType.number,
                onChanged: (value) => _calculatePrice(),
              ),
              const SizedBox(height: 10),
              const Text('Min: 100, Max: 10.000',
                  style: TextStyle(color: Colors.grey)),
              const SizedBox(height: 24),

              // Info Harga
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text('Total Harga:',
                      style:
                          TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  Text(
                    'Rp ${_totalPrice.toStringAsFixed(0)}',
                    style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.deepPurple),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // Tombol Submit
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    // Logika submit
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  child: const Text('Buat Pesanan',
                      style: TextStyle(fontSize: 16)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
