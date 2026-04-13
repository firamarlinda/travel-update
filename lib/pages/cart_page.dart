import 'package:flutter/material.dart';
import 'bayar_page.dart';

class CartPage extends StatelessWidget {
  final List cart;

  CartPage({required this.cart});

  @override
  Widget build(BuildContext context) {
    int total = 0;
    cart.forEach((item) {
      total += item['harga'] as int;
    });

    return Scaffold(
      appBar: AppBar(title: Text("Keranjang")),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              itemCount: cart.length,
              itemBuilder: (context, index) {
                return ListTile(
                  title: Text(cart[index]['nama']),
                  subtitle: Text("Rp ${cart[index]['harga']}"),
                );
              },
            ),
          ),
          Text("Total: Rp $total"),
          ElevatedButton(
            child: Text("Bayar"),
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => BayarPage()),
              );
            },
          ),
        ],
      ),
    );
  }
}
