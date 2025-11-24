import 'package:flutter/material.dart';

class FundsScreen extends StatefulWidget {
  const FundsScreen({super.key});

  @override
  State<FundsScreen> createState() => _FundsScreenState();
}

class _FundsScreenState extends State<FundsScreen> {
  String _selectedMethod = 'bank_transfer';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tambah Dana'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            TextFormField(
              decoration: const InputDecoration(
                labelText: 'Jumlah Deposit',
                prefixIcon: Icon(Icons.attach_money),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 24),
            Text(
              'Pilih Metode Pembayaran',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
            ),
            
            // Pilihan Metode
            RadioListTile(
              title: const Text('Transfer Bank (BCA/Mandiri/BRI)'),
              value: 'bank_transfer',
              groupValue: _selectedMethod,
              onChanged: (String? value) {
                setState(() { _selectedMethod = value!; });
              },
            ),
            RadioListTile(
              title: const Text('E-Wallet (OVO/GOPAY/DANA)'),
              value: 'ewallet',
              groupValue: _selectedMethod,
              onChanged: (String? value) {
                setState(() { _selectedMethod = value!; });
              },
            ),
            RadioListTile(
              title: const Text('QRIS (Scan QR)'),
              value: 'qris',
              groupValue: _selectedMethod,
              onChanged: (String? value) {
                setState(() { _selectedMethod = value!; });
              },
            ),
            
            const SizedBox(height: 24),
            
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // Logika deposit
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                ),
                child: const Text('Buat Deposit', style: TextStyle(fontSize: 16)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}