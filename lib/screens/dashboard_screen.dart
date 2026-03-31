import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../services/auth_service.dart';
import '../widgets/product_card.dart';
import 'product_detail_screen.dart';
import 'login_screen.dart';
import 'payment_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({Key? key}) : super(key: key);

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final AuthService _authService = AuthService();
  String _userName = '';
  List<Product> _cartItems = [];
  double _totalSales = 0.0;

  final List<Product> _products = [
    Product(
      id: 1,
      name: 'Blangkon Batik',
      description:
          'Penutup kepala tradisional Jawa, menambah wibawa dan karisma.',
      price: 75000,
      image: 'blangkon.jpg',
    ),
    Product(
      id: 2,
      name: 'Selendang Batik',
      description:
          'Syal atau selendang serbaguna, pelengkap busana yang elegan.',
      price: 90000,
      image: 'selendang.jpg',
    ),
    Product(
      id: 3,
      name: 'Kemeja Batik Lengan Panjang',
      description: 'Kemeja batik pria modern, ideal untuk acara formal.',
      price: 250000,
      image: 'batik2.jpg',
    ),
    Product(
      id: 4,
      name: 'Kemeja Etnik Pria',
      description: 'Kemeja lengan pendek dengan aksen etnik di dada.',
      price: 180000,
      image: 'batik.jpg',
    ),
    Product(
      id: 5,
      name: 'Sepatu Batik Bayi',
      description: 'Sepatu slip-on bayi yang lucu, nyaman dan stylish.',
      price: 65000,
      image: 'sepatu.jpg',
    ),
    Product(
      id: 6,
      name: 'Sabuk Obi Batik',
      description: 'Ikat pinggang wanita model obi, menonjolkan siluet.',
      price: 110000,
      image: 'sabuk.jpg',
    ),
    Product(
      id: 7,
      name: 'Cardigan Batik Parang',
      description: 'Cardigan rajut unisex dengan motif parang yang ikonik.',
      price: 220000,
      image: 'cardigan.jpg',
    ),
    Product(
      id: 8,
      name: 'Kain Sarung Batik',
      description: 'Kain sarung batik tulis/cap dengan warna klasik.',
      price: 175000,
      image: 'sarung.jpg',
    ),
  ];

  @override
  void initState() {
    super.initState();
    _loadUserData();
  }

  Future<void> _loadUserData() async {
    final user = await _authService.getCurrentUser();
    if (user != null) {
      setState(() {
        _userName = user.fullName;
      });
    }
  }

  void _addToCart(Product product) {
    setState(() {
      Product? existing;
      for (var item in _cartItems) {
        if (item.id == product.id) {
          existing = item;
          break;
        }
      }

      if (existing != null) {
        existing.quantity++;
      } else {
        _cartItems.add(
          Product(
            id: product.id,
            name: product.name,
            description: product.description,
            price: product.price,
            image: product.image,
            quantity: 1,
          ),
        );
      }

      _updateTotal();
    });

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${product.name} ditambahkan ke keranjang!')),
    );
  }

  void _updateTotal() {
    _totalSales = _cartItems.fold(
      0,
      (sum, p) => sum + (p.price * p.quantity),
    );
  }

  void _showDetail(Product product) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => ProductDetailScreen(product: product),
      ),
    );
  }

  void _goToPayment() {
    if (_cartItems.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Keranjang kosong!')),
      );
      return;
    }

    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => PaymentScreen(
          initialCart: List<Product>.from(_cartItems),
          onPaymentSuccess: () {
            setState(() {
              _cartItems.clear();
              _updateTotal();
            });
          },
          onCartUpdated: (List<Product> updatedCart) {
            setState(() {
              _cartItems = List<Product>.from(updatedCart);
              _updateTotal();
            });
          },
        ),
      ),
    );
  }

  void _showMenu(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) => Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _buildMenuButton(Icons.phone, 'Call Center', () {
              Navigator.pushNamed(context, '/call');
            }),
            _buildMenuButton(Icons.message, 'SMS Center', () {
              Navigator.pushNamed(context, '/sms');
            }),
            _buildMenuButton(Icons.location_on, 'Lokasi Agen', () {
              Navigator.pushNamed(context, '/maps');
            }),
            _buildMenuButton(Icons.person, 'Update User & Password', () {
              Navigator.pushNamed(context, '/update');
            }),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Tutup'),
              style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF800000)),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuButton(IconData icon, String label, VoidCallback onTap) {
    return ListTile(
      leading: Icon(icon, color: const Color(0xFF8B4513)),
      title: Text(label),
      onTap: () {
        Navigator.pop(context);
        onTap();
      },
    );
  }

  void _handleLogout() async {
    await _authService.logout();
    if (!mounted) return;
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const LoginScreen()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Blangkis Shop'),
        backgroundColor: const Color(0xFF8B4513),
        foregroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.more_vert),
            onPressed: () => _showMenu(context),
          ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: _handleLogout,
            tooltip: 'Logout',
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [const Color(0xFF8B4513), const Color(0xFF800000)],
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Halo, $_userName!',
                  style: const TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Selamat berbelanja!',
                  style: TextStyle(fontSize: 16, color: Colors.white70),
                ),
              ],
            ),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.all(16),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                childAspectRatio: 0.75,
                crossAxisSpacing: 16,
                mainAxisSpacing: 16,
              ),
              itemCount: _products.length,
              itemBuilder: (context, index) {
                final product = _products[index];
                return ProductCard(
                  product: product,
                  onImageTap: () => _addToCart(product),
                  onNameTap: () => _showDetail(product),
                );
              },
            ),
          ),
          GestureDetector(
            onTap: _goToPayment,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(color: const Color(0xFF8B4513)),
              child: Text(
                'Total: Rp ${_totalSales.toStringAsFixed(0)}',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
