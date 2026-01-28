import 'package:flutter/material.dart';

class KategoriKeringPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFAF9F6),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          'Kering',
          style: TextStyle(
            color: Color(0xFF2E5E39),
            fontWeight: FontWeight.bold,
          ),
        ),
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white),
          onPressed: () => Navigator.pop(context),
          style: ButtonStyle(
            backgroundColor:
                MaterialStateProperty.all(Color(0xFF2E5E39)), // hijau
            shape: MaterialStateProperty.all(
              RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            // Gambar lidi kering
            ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: Image.asset(
                'assets/images/lidi_kering.jpg', // ganti sesuai gambar kamu
                width: double.infinity,
                height: 200,
                fit: BoxFit.cover,
              ),
            ),
            SizedBox(height: 16),

            // Rincian
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                "Rincian:",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ),
            SizedBox(height: 8),
            Align(
              alignment: Alignment.centerLeft,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("• Lidi Kering Rp.3.800/kg",
                      style: TextStyle(color: Colors.red[900])),
                  SizedBox(height: 4),
                  Text("• Lidi Kering potong pangkal Rp.3.500/kg",
                      style: TextStyle(color: Colors.red[900])),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
