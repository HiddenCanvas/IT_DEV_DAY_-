import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Flutter Demo',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
      ),
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final List<Map<String, dynamic>> data = [
    {"name": "Ilham Wisnu", "nim": "202410101001", "ipk": 3.85},
    {"name": "Budi Santoso", "nim": "202410101002", "ipk": 3.72},
    {"name": "Siti Nurhaliza", "nim": "202410101003", "ipk": 3.91},
    {"name": "Andi Pratama", "nim": "202410101004", "ipk": 3.45},
    {"name": "Dewi Lestari", "nim": "202410101005", "ipk": 3.68},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Daftar Mahasiswa"),
        backgroundColor: const Color(0xFF3F53B4),
        foregroundColor: Colors.white,
      ),
      body: ListView.builder(
        itemCount: data.length,
        itemBuilder: (context, index) => TileMahasiswa(
          name: data[index]["name"],
          nim: data[index]["nim"],
          ipk: data[index]["ipk"],
        ),
      ),
    );
  }
}

class TileMahasiswa extends StatelessWidget {
  const TileMahasiswa({
    super.key,
    required this.name,
    required this.nim,
    required this.ipk,
  });

  final String name;
  final String nim;
  final double ipk;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) =>
                DetailMahasiswa(name: name, nim: nim, ipk: ipk),
          ),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(8.0),
        child: Row(
          children: [
            CircleAvatar(
              radius: 32,
              child: Text(
                name[0],
                style: const TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [Text(name), Text("NIM: $nim")],
              ),
            ),
            Row(
              children: [
                Text("IPK: $ipk"),
                const SizedBox(width: 8),
                const Icon(Icons.chevron_right),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class DetailMahasiswa extends StatelessWidget {
  const DetailMahasiswa({
    super.key,
    required this.name,
    required this.nim,
    required this.ipk,
  });

  final String name;
  final String nim;
  final double ipk;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Detail Mahasiswa")),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Text(name, style: const TextStyle(fontSize: 22)),
            Text("NIM: $nim"),
            Text("IPK: $ipk"),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Back"),
            ),
          ],
        ),
      ),
    );
  }
}
