import 'package:flutter/material.dart';

void main() {
  runApp(const WifiVoucherApp());
}

class WifiVoucherApp extends StatelessWidget {
  const WifiVoucherApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Voucher WiFi',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF1976D2),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1976D2),
        ),
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const LoginPage(),
        '/home': (context) => const VoucherListPage(),
        '/detail': (context) => const VoucherDetailPage(),
      },
    );
  }
}

// ---------------------------------------------------------------------------
// MODEL DATA
// ---------------------------------------------------------------------------

class Voucher {
  final String id;
  final String name;
  final String description;
  final int price; // dalam rupiah
  final String speed; // Mbps
  final String quota; // GB / Unlimited
  final String duration; // jam / hari

  Voucher({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.speed,
    required this.quota,
    required this.duration,
  });
}

// Dummy data voucher
final List<Voucher> vouchers = [
  Voucher(
    id: 'v1',
    name: 'Voucher Hemat 2 Jam',
    description:
        'Cocok untuk sekadar cek email, chat, atau browsing ringan. Masa aktif hanya untuk 1 perangkat.',
    price: 3000,
    speed: '10 Mbps',
    quota: 'Unlimited (FUP ringat)',
    duration: '2 Jam',
  ),
  Voucher(
    id: 'v2',
    name: 'Voucher Harian 24 Jam',
    description:
        'Paket favorit untuk kerja dan belajar online. Support sampai 2 perangkat bersamaan.',
    price: 10000,
    speed: '20 Mbps',
    quota: 'Unlimited (FUP sedang)',
    duration: '24 Jam',
  ),
  Voucher(
    id: 'v3',
    name: 'Voucher Gaming 12 Jam',
    description:
        'Ping stabil dan prioritas untuk game online. Disarankan gunakan kabel LAN atau dekat dengan router.',
    price: 15000,
    speed: '30 Mbps',
    quota: 'Unlimited (FUP sedang)',
    duration: '12 Jam',
  ),
  Voucher(
    id: 'v4',
    name: 'Voucher Keluarga 7 Hari',
    description:
        'Paket mingguan untuk keluarga. Bisa digunakan sampai 5 perangkat sekaligus.',
    price: 50000,
    speed: '20 Mbps',
    quota: '200 GB',
    duration: '7 Hari',
  ),
];

// ---------------------------------------------------------------------------
// HALAMAN 1: LOGIN
// ---------------------------------------------------------------------------

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  bool _obscure = true;

  void _doLogin() {
    // UTS cukup dummy login, tidak pakai backend
    if (_usernameController.text.isEmpty ||
        _passwordController.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Username dan password wajib diisi'),
        ),
      );
      return;
    }

    Navigator.pushReplacementNamed(context, '/home');
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Area logo sesuai wireframe (lingkaran besar abu-abu)
                Container(
                  width: size.width * 0.5,
                  height: size.width * 0.5,
                  decoration: BoxDecoration(
                    color: Colors.grey.shade200,
                    shape: BoxShape.circle,
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Icon(Icons.wifi, size: 64, color: Colors.grey),
                      SizedBox(height: 8),
                      Text(
                        'WIFI VOUCHER',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          letterSpacing: 1.2,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 32),

                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Username',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey.shade700,
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                TextField(
                  controller: _usernameController,
                  decoration: InputDecoration(
                    hintText: 'Masukkan username',
                    filled: true,
                    fillColor: Colors.grey.shade100,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
                const SizedBox(height: 16),

                Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Password',
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey.shade700,
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                TextField(
                  controller: _passwordController,
                  obscureText: _obscure,
                  decoration: InputDecoration(
                    hintText: 'Masukkan password',
                    filled: true,
                    fillColor: Colors.grey.shade100,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: BorderSide.none,
                    ),
                    suffixIcon: IconButton(
                      icon:
                          Icon(_obscure ? Icons.visibility : Icons.visibility_off),
                      onPressed: () {
                        setState(() {
                          _obscure = !_obscure;
                        });
                      },
                    ),
                  ),
                ),
                const SizedBox(height: 8),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {},
                    child: const Text(
                      'Lupa Password?',
                      style: TextStyle(fontSize: 12),
                    ),
                  ),
                ),
                const SizedBox(height: 8),

                SizedBox(
                  width: double.infinity,
                  height: 48,
                  child: FilledButton(
                    onPressed: _doLogin,
                    child: const Text(
                      'SIGN IN',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        letterSpacing: 1.3,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// HALAMAN 2: LIST VOUCHER
// ---------------------------------------------------------------------------

class VoucherListPage extends StatefulWidget {
  const VoucherListPage({super.key});

  @override
  State<VoucherListPage> createState() => _VoucherListPageState();
}

class _VoucherListPageState extends State<VoucherListPage> {
  int _currentIndex = 0; // untuk BottomNavigationBar

  void _onBottomNavTap(int index) {
    setState(() {
      _currentIndex = index;
    });

    if (index != 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
            index == 1
                ? 'Halaman Riwayat belum diimplementasi (dummy).'
                : 'Halaman Profil belum diimplementasi (dummy).',
          ),
          duration: const Duration(seconds: 1),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Pilih Voucher WiFi'),
        centerTitle: true,
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.filter_list),
          ),
        ],
      ),
      body: ListView.separated(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 80),
        itemCount: vouchers.length,
        separatorBuilder: (_, __) => const SizedBox(height: 12),
        itemBuilder: (context, index) {
          final voucher = vouchers[index];

          return GestureDetector(
            onTap: () {
              Navigator.pushNamed(
                context,
                '/detail',
                arguments: voucher,
              );
            },
            child: Card(
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18),
              ),
              color: Colors.grey.shade100,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Row(
                  children: [
                    // Thumbnail kotak abu-abu (sesuai wireframe)
                    Container(
                      width: 70,
                      height: 70,
                      decoration: BoxDecoration(
                        color: Colors.grey.shade300,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Icon(Icons.wifi, size: 36, color: Colors.grey),
                    ),
                    const SizedBox(width: 12),
                    // Info voucher
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            voucher.name,
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '${voucher.speed}  •  ${voucher.quota}',
                            style: TextStyle(
                              fontSize: 12,
                              color: Colors.grey.shade700,
                            ),
                          ),
                          const SizedBox(height: 2),
                          Text(
                            'Masa aktif: ${voucher.duration}',
                            style: TextStyle(
                              fontSize: 11,
                              color: Colors.grey.shade700,
                            ),
                          ),
                          const SizedBox(height: 6),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                'Rp ${voucher.price}',
                                style: const TextStyle(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 14,
                                ),
                              ),
                              Text(
                                'Tap untuk detail',
                                style: TextStyle(
                                  fontSize: 11,
                                  color: Colors.grey.shade600,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),

      // BottomNavigationBar supaya mirip wireframe tengah
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: _onBottomNavTap,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.receipt_long_outlined),
            label: 'Riwayat',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// HALAMAN 3: DETAIL VOUCHER
// ---------------------------------------------------------------------------

class VoucherDetailPage extends StatelessWidget {
  const VoucherDetailPage({super.key});

  void _showSuccessDialog(BuildContext context, Voucher voucher) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Pembelian Berhasil'),
        content: Text(
          'Voucher "${voucher.name}" berhasil dibeli.\n\n'
          'Kode voucher dan password WiFi akan dikirim via email / WhatsApp (dummy).',
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context); // tutup dialog
              Navigator.pop(context); // kembali ke list
            },
            child: const Text('OK'),
          )
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final Voucher voucher =
        ModalRoute.of(context)!.settings.arguments as Voucher;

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
              // Gambar besar seperti di wireframe kanan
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
                voucher.name,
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
                voucher.description,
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
                    _detailRow('Kecepatan', voucher.speed),
                    _detailRow('Kuota', voucher.quota),
                    _detailRow('Masa Aktif', voucher.duration),
                    _detailRow('Harga', 'Rp ${voucher.price}'),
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
                      onPressed: () => _showSuccessDialog(context, voucher),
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
