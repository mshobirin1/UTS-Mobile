import 'package:flutter/material.dart';

class VoucherDetailPage extends StatelessWidget {
  final String name;
  final int price;
  final String speed;
  final String quota;
  final String duration;

  const VoucherDetailPage({
    super.key,
    required this.name,
    required this.price,
    required this.speed,
    required this.quota,
    required this.duration,
  });

  void _showSuccessDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Pembelian Berhasil'),
        content: Text(
          'Voucher "$name" berhasil dibeli.\n\n'
          'Kode voucher dan password WiFi akan dikirim '
          'via email / WhatsApp (dummy).',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context); // tutup dialog
              Navigator.pop(context); // kembali ke halaman list
            },
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Voucher'),
        centerTitle: true,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Gambar besar abu-abu (mirip wireframe kanan)
              Container(
                height: 180,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.grey.shade200,
                  borderRadius: BorderRadius.circular(24),
                ),
                child: const Center(
                  child: Icon(Icons.wifi, size: 72, color: Colors.grey),
                ),
              ),
              const SizedBox(height: 16),

              Text(
                name,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),

              Row(
                children: [
                  const Icon(Icons.star, size: 18, color: Colors.amber),
                  const Icon(Icons.star, size: 18, color: Colors.amber),
                  const Icon(Icons.star, size: 18, color: Colors.amber),
                  const Icon(Icons.star_half, size: 18, color: Colors.amber),
                  Icon(Icons.star, size: 18, color: Colors.grey.shade400),
                  const SizedBox(width: 6),
                  Text(
                    '4.5 • Paket populer',
                    style: TextStyle(
                      fontSize: 12,
                      color: Colors.grey.shade700,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),

              Text(
                'Paket WiFi dengan kecepatan $speed, kuota $quota '
                'dan masa aktif $duration. Cocok untuk kebutuhan '
                'internet harianmu.',
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey.shade800,
                ),
              ),
              const SizedBox(height: 16),

              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: Colors.grey.shade100,
                ),
                child: Column(
                  children: [
                    _detailRow('Kecepatan', speed),
                    _detailRow('Kuota', quota),
                    _detailRow('Masa Aktif', duration),
                    _detailRow('Harga', 'Rp $price'),
                  ],
                ),
              ),
              const SizedBox(height: 24),

              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () => Navigator.pop(context),
                      icon: const Icon(Icons.arrow_back),
                      label: const Text('Kembali'),
                      style: OutlinedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: FilledButton.icon(
                      onPressed: () => _showSuccessDialog(context),
                      icon: const Icon(Icons.shopping_cart_checkout),
                      label: const Text('Beli Sekarang'),
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _detailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 13,
                color: Colors.grey.shade700,
              ),
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}
