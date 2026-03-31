import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class SmsCenterScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('SMS ke Penjual')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.message, size: 80, color: const Color(0xFF8B4513)),
            const SizedBox(height: 20),
            const Text(
              'Kirim Pesan',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              icon: const Icon(Icons.message),
              label: const Text('Kirim SMS'),
              onPressed: () async {
                final Uri uri = Uri.parse("sms:+628123456789?body=Halo%2C%20saya%20ingin%20memesan%20produk%20Anda.");
                if (await canLaunchUrl(uri)) {
                  await launchUrl(uri);
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}