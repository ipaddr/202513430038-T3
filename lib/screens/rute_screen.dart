import 'package:flutter/material.dart';

import '../../widgets/bottom_nav.dart';

class RuteScreen extends StatefulWidget {
  const RuteScreen({super.key});

  @override
  State<RuteScreen> createState() => _RuteScreenState();
}

class _RuteScreenState extends State<RuteScreen> {
  // Indeks rute yang sedang ditampilkan deskripsinya
  int? expandedIndex;

  // Dummy data rute TransPadang
  final List<Map<String, String>> ruteList = [
    {
      'kode': 'K1',
      'tujuan': 'Pasar Raya - Lubuk Buaya',
      'deskripsi':
          'Rute melalui: Pasar Raya → Rimbo Kaluang → Khatib Sulaiman → Air Tawar → Tabiang → Lubuk Buaya.',
    },
    {
      'kode': 'K2',
      'tujuan': 'Pasar Raya - Bungus',
      'deskripsi': 'Rute melalui: Pasar Raya → Sawahan → Teluk Bayur → Bungus.',
    },
    {
      'kode': 'K3',
      'tujuan': 'Pasar Baru - Indarung',
      'deskripsi':
          'Rute melalui: Pasar Baru → GOR Haji Agus Salim → Kampus Unand → Indarung.',
    },
    {
      'kode': 'K4',
      'tujuan': 'Pasar Raya - Tabing',
      'deskripsi':
          'Rute melalui: Pasar Raya → Jl. Veteran → Ulak Karang → Tabing.',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rute TransPadang'),
        backgroundColor: const Color(0xFF1565C0),
        centerTitle: true,
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: ruteList.length,
        itemBuilder: (context, index) {
          final rute = ruteList[index];
          final isExpanded = expandedIndex == index;

          return Card(
            margin: const EdgeInsets.symmetric(vertical: 8),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(15),
            ),
            elevation: 4,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                children: [
                  Row(
                    children: [
                      // Icon bus di kiri
                      Image.asset('assets/bus_icon.png', width: 40, height: 40),
                      const SizedBox(width: 12),

                      // Informasi utama rute
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              rute['kode']!,
                              style: const TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              rute['tujuan']!,
                              style: const TextStyle(
                                fontSize: 14,
                                color: Colors.black87,
                              ),
                            ),
                          ],
                        ),
                      ),

                      // Icon info di kanan
                      IconButton(
                        icon: Icon(
                          isExpanded ? Icons.info : Icons.info_outline,
                          color: Colors.blueAccent,
                          size: 26,
                        ),
                        onPressed: () {
                          setState(() {
                            expandedIndex = isExpanded ? null : index;
                          });
                        },
                      ),
                    ],
                  ),

                  // Box deskripsi muncul jika ditekan
                  if (isExpanded)
                    Container(
                      width: double.infinity,
                      margin: const EdgeInsets.only(top: 10),
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.blue.shade50,
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        rute['deskripsi']!,
                        style: const TextStyle(
                          fontSize: 13,
                          color: Colors.black87,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          );
        },
      ),

      // Bottom Navigation
      bottomNavigationBar: const BottomNav(currentIndex: 1),
    );
  }
}
