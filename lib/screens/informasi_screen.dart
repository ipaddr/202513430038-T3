import 'package:flutter/material.dart';

import '../widgets/bottom_nav.dart';

class InformasiScreen extends StatefulWidget {
  const InformasiScreen({super.key});

  @override
  State<InformasiScreen> createState() => _InformasiScreenState();
}

class _InformasiScreenState extends State<InformasiScreen> {
  // Contoh data dummy
  final List<Map<String, dynamic>> informasiList = [
    {
      'judul': 'Harga Tiket',
      'isi':
          'Tarif TransPadang sebesar Rp 3.500 untuk umum dan Rp 2.000 untuk pelajar/mahasiswa. Pembayaran dilakukan secara tunai kepada kondektur.',
      'icon': Icons.attach_money,
    },
    {
      'judul': 'Rute K1',
      'isi':
          'Rute K1 melayani perjalanan dari Pasar Raya menuju Lubuk Buaya melalui Rimbo Kaluang, Khatib Sulaiman, Air Tawar, Tabiang, dan Lubuk Buaya.',
      'icon': Icons.alt_route,
    },
    {
      'judul': 'Tentang Aplikasi',
      'isi':
          'Ruteku adalah aplikasi yang membantu pengguna mengetahui rute, halte, serta informasi terkini TransPadang. Dikembangkan untuk mempermudah mobilitas masyarakat.',
      'icon': Icons.info_outline,
    },
  ];

  // Untuk melacak mana yang sedang terbuka
  int? _expandedIndex;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Informasi'),
        backgroundColor: const Color(0xFF1565C0),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: informasiList.length,
        itemBuilder: (context, index) {
          final info = informasiList[index];
          final bool isExpanded = _expandedIndex == index;

          return Card(
            elevation: 3,
            margin: const EdgeInsets.symmetric(vertical: 8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: InkWell(
              borderRadius: BorderRadius.circular(12),
              onTap: () {
                setState(() {
                  _expandedIndex = isExpanded ? null : index;
                });
              },
              child: Padding(
                padding: const EdgeInsets.all(12.0),
                child: Column(
                  children: [
                    Row(
                      children: [
                        Icon(info['icon'], color: Colors.blueAccent),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            info['judul'],
                            style: const TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        Icon(
                          isExpanded
                              ? Icons.keyboard_arrow_up
                              : Icons.keyboard_arrow_down,
                          color: Colors.grey[700],
                        ),
                      ],
                    ),
                    if (isExpanded) ...[
                      const SizedBox(height: 8),
                      Divider(color: Colors.grey[300]),
                      const SizedBox(height: 8),
                      Text(
                        info['isi'],
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.black87,
                          height: 1.5,
                        ),
                        textAlign: TextAlign.justify,
                      ),
                    ],
                  ],
                ),
              ),
            ),
          );
        },
      ),
      bottomNavigationBar: const BottomNav(currentIndex: 3),
    );
  }
}
