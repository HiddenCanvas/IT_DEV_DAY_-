class DetailMahasiswaPage extends StatelessWidget {
  const DetailMahasiswaPage({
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
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(name),
            Text("NIM: $nim"),
            Text("IPK: $ipk"),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () => Navigator.pop(context),
              child: const Text("Back to Home"),
            ),
          ],
        ),
      ),
    );
  }
}
