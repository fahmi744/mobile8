import 'package:flutter/material.dart';
import 'package:match8/theme_provider.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

class Homepage extends StatefulWidget {
  const Homepage({super.key});

  @override
  State<Homepage> createState() => _HomepageState();
}

class _HomepageState extends State<Homepage> {
  TextEditingController _namaController = TextEditingController();
  String savedName = "";

  @override
  void initState() {
    super.initState();
    _loadName();
  }

  // Ambil nama saat aplikasi dibuka
  void _loadName() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      savedName = prefs.getString("nama_pengguna") ?? "";
    });
  }

  // Simpan nama saat tombol ditekan
  void _saveName() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString("nama_pengguna", _namaController.text);

    setState(() {
      savedName = _namaController.text;
    });

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text("Nama berhasil disimpan!")),
    );
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text('Pengaturan tema'),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            // === INPUT NAMA ===
            TextField(
              controller: _namaController,
              decoration: InputDecoration(
                labelText: "Masukkan Nama Pengguna",
                border: OutlineInputBorder(),
              ),
            ),

            const SizedBox(height: 10),

            ElevatedButton(
              onPressed: _saveName,
              child: const Text("Simpan Nama"),
            ),

            const SizedBox(height: 20),

            // Tampilkan hasil simpan
            Text(
              "Nama tersimpan: $savedName",
              style: TextStyle(fontSize: 18),
            ),

            const SizedBox(height: 40),

            // === SWITCH MODE GELAP ===
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text('Mode Gelap', style: TextStyle(fontSize: 20)),
                Switch(
                  value: themeProvider.isDarkMode,
                  onChanged: (value) {
                    final provider =
                        Provider.of<ThemeProvider>(context, listen: false);
                    provider.toggleTheme(value);
                  },
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
