import 'package:flutter/material.dart';

class MenuPage extends StatelessWidget {
  const MenuPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Daftar menu sesuai permintaan Anda
    final List<Map<String, String>> menuItems = [
      {
        'nama': 'Ayam Bakar Spesial',
        'harga': 'Rp 25.000',
        'img':
            'https://images.unsplash.com/photo-1598515214211-89d3c73ae83b?w=300',
      },
      {
        'nama': 'Sambal Lalapan',
        'harga': 'Rp 5.000',
        'img':
            'https://images.unsplash.com/photo-1604328700072-491b22e1713d?w=300',
      },
      {
        'nama': 'Nasi Putih',
        'harga': 'Rp 7.000',
        'img':
            'https://images.unsplash.com/photo-1516684732162-798a0062be99?w=300',
      },
      {
        'nama': 'Air Mineral',
        'harga': 'Rp 4.000',
        'img':
            'https://images.unsplash.com/photo-1548839140-29a749e1cf4d?w=300',
      },
      {
        'nama': 'Es Teh Manis',
        'harga': 'Rp 6.000',
        'img':
            'https://images.unsplash.com/photo-1556679343-c7306c1976bc?w=300',
      },
      {
        'nama': 'Teh Tawar',
        'harga': 'Rp 3.000',
        'img':
            'https://images.unsplash.com/photo-1556679343-c7306c1976bc?w=300',
      },
    ];

    return Scaffold(
      // Latar belakang krem hangat
      backgroundColor: const Color.fromARGB(255, 206, 202, 195),
      appBar: AppBar(
        title: const Text(
          'Menu Ayam Bakar',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color.fromARGB(255, 62, 53, 49), // Cokelat Tua
        foregroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.shopping_cart),
            onPressed: () {
              // Navigasi ke halaman keranjang
            },
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(15),
              itemCount: menuItems.length,
              itemBuilder: (context, index) {
                return Card(
                  elevation: 3,
                  margin: const EdgeInsets.only(bottom: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        // Gambar Menu
                        ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.network(
                            menuItems[index]['img']!,
                            width: 80,
                            height: 80,
                            fit: BoxFit.cover,
                            errorBuilder:
                                (context, error, stackTrace) => Container(
                                  width: 80,
                                  height: 80,
                                  color: Colors.orange[100],
                                  child: const Icon(
                                    Icons.fastfood,
                                    color: Colors.orange,
                                  ),
                                ),
                          ),
                        ),
                        const SizedBox(width: 15),
                        // Nama dan Harga
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                menuItems[index]['nama']!,
                                style: const TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xFF5D4037), // Cokelat
                                ),
                              ),
                              const SizedBox(height: 5),
                              Text(
                                menuItems[index]['harga']!,
                                style: TextStyle(
                                  fontSize: 16,
                                  color: Colors.orange[900], // Orange Tua
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                        // Tombol Tambah
                        ElevatedButton(
                          onPressed: () {
                            // Logika tambah ke keranjang
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.orange[800],
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                            elevation: 0,
                          ),
                          child: const Text('Tambah'),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          // Tombol Bayar di Bagian Bawah
          Container(
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(25),
                topRight: Radius.circular(25),
              ),
              boxShadow: [BoxShadow(color: Colors.black12, blurRadius: 10)],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text('Total Pesanan', style: TextStyle(color: Colors.grey)),
                    Text(
                      'Rp 0',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF6D4C41),
                      ),
                    ),
                  ],
                ),
                ElevatedButton(
                  onPressed: () {
                    // Navigasi ke halaman Bayar
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF6D4C41),
                    padding: const EdgeInsets.symmetric(
                      horizontal: 40,
                      vertical: 15,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    'Bayar Sekarang',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
