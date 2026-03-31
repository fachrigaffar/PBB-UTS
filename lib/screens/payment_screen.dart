import 'package:flutter/material.dart';
import '../models/product_model.dart';

class PaymentScreen extends StatefulWidget {
  final List<Product> initialCart;
  final Function(List<Product>) onCartUpdated;
  final VoidCallback onPaymentSuccess;

  const PaymentScreen({
    Key? key,
    required this.initialCart,
    required this.onCartUpdated,
    required this.onPaymentSuccess,
  }) : super(key: key);

  @override
  State<PaymentScreen> createState() => _PaymentScreenState();
}

class _PaymentScreenState extends State<PaymentScreen> {
  late List<Product> _localCart;
  final _paymentController = TextEditingController();
  double _change = 0.0;

  @override
  void initState() {
    super.initState();
    _localCart = List<Product>.from(widget.initialCart);
  }

  double _calculateTotal() {
    return _localCart.fold(0, (sum, p) => sum + (p.price * p.quantity));
  }

  void _updateQuantity(int productId, int delta) {
    final index = _localCart.indexWhere((p) => p.id == productId);
    if (index == -1) return;

    setState(() {
      _localCart[index].quantity += delta;

      // Hapus jika quantity <= 0
      if (_localCart[index].quantity <= 0) {
        _localCart.removeAt(index);
      }
    });

    // Update ke dashboard
    widget.onCartUpdated(_localCart);
  }

  void _calculateChange(String paymentText) {
    final payment = double.tryParse(paymentText) ?? 0;
    setState(() {
      _change = payment - _calculateTotal();
    });
  }

  void _handlePay() {
    if (_change < 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Uang pembayaran kurang!')),
      );
      return;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Pembayaran berhasil!'),
        backgroundColor: Colors.green,
      ),
    );

    widget.onPaymentSuccess();
    Navigator.pop(context);
  }

  void _handleCancel() {
    // Update ke dashboard tanpa mengubah _localCart
    widget.onCartUpdated(_localCart);
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final total = _calculateTotal();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pembayaran'),
        backgroundColor: const Color(0xFF8B4513),
        foregroundColor: Colors.white,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: _handleCancel,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Produk yang Dibeli:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Expanded(
              child: _localCart.isEmpty
                  ? const Center(child: Text('Keranjang kosong'))
                  : ListView.builder(
                      itemCount: _localCart.length,
                      itemBuilder: (context, index) {
                        final p = _localCart[index];
                        return Card(
                          margin: const EdgeInsets.only(bottom: 8),
                          child: ListTile(
                            leading: CircleAvatar(
                              backgroundImage:
                                  AssetImage('assets/images/${p.image}'),
                              backgroundColor: Colors.grey[200],
                            ),
                            title: Text(p.name),
                            subtitle: Text('Rp ${p.price.toStringAsFixed(0)}'),
                            trailing: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.remove, size: 18),
                                  onPressed: () => _updateQuantity(p.id, -1),
                                ),
                                Text(
                                  ' ${p.quantity} ',
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.add, size: 18),
                                  onPressed: () => _updateQuantity(p.id, 1),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    ),
            ),
            const Divider(),
            const Text(
              'Ringkasan:',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Total:'),
                        Text(
                          'Rp ${total.toStringAsFixed(0)}',
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      controller: _paymentController,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'Jumlah Bayar',
                        border: OutlineInputBorder(),
                      ),
                      onChanged: _calculateChange,
                    ),
                    const SizedBox(height: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text('Kembalian:'),
                        Text(
                          'Rp ${_change >= 0 ? _change.toStringAsFixed(0) : '0'}',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: _change >= 0 ? Colors.green : Colors.red,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton.icon(
                    onPressed: total == 0 ? null : _handlePay,
                    icon: const Icon(Icons.check, color: Colors.white),
                    label: const Text('Bayar', style: TextStyle(fontSize: 16)),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: OutlinedButton.icon(
                    onPressed: _handleCancel,
                    icon: const Icon(Icons.close, color: Colors.red),
                    label: const Text(
                      'Batalkan',
                      style: TextStyle(fontSize: 16, color: Colors.red),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
