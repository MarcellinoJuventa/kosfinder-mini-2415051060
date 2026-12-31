import 'package:flutter/material.dart';

const String studentName = 'Marcellino Juventa Kurniantara';
const String studentId = '2415051060';

void main() => runApp(const KosFinderMini());

class Kos {
  const Kos(this.nama, this.lokasi, this.harga);
  final String nama;
  final String lokasi;
  final int harga;
}

class KosFinderMini extends StatelessWidget {
  const KosFinderMini({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'KosFinder Mini',
      theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.indigo),
      home: const KosListPage(),
    );
  }
}

class KosListPage extends StatefulWidget {
  const KosListPage({super.key});

  @override
  State<KosListPage> createState() => _KosListPageState();
}

class _KosListPageState extends State<KosListPage> {
  final daftar = const [
    Kos('Kos Melati', 'Singaraja', 750000),
    Kos('Kos Kenanga', 'Sukasada', 650000),
    Kos('Kos Cempaka', 'Singaraja', 850000),
    Kos('Kos Anggrek', 'Buleleng', 700000),
    Kos('Kos Mawar', 'Singaraja', 950000),
    Kos('Kos Teratai', 'Sukasada', 600000),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('KosFinder Mini')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '$studentId - $studentName',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Expanded(
              child: ListView.builder(
                itemCount: daftar.length,
                itemBuilder: (context, index) {
                  final kos = daftar[index];
                  return Card(
                    child: ListTile(
                      title: Text(kos.nama),
                      subtitle: Text('${kos.lokasi} • Rp${kos.harga}/bulan'),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
