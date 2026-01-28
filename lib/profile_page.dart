import 'package:flutter/material.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({Key? key}) : super(key: key);

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  bool isEditing = false;

  final TextEditingController nameController =
      TextEditingController(text: 'Burhanudin');
  final TextEditingController phoneController =
      TextEditingController(text: '082233xxxxxx');
  final TextEditingController passwordController =
      TextEditingController(text: '123456789');

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFAF9F6),
      body: Column(
        children: [
          Container(
            height: 130,
            color: Color(0xFF2E5E39),
            padding: const EdgeInsets.only(top: 40, left: 16),
            alignment: Alignment.topLeft,
            child: IconButton(
              icon: Icon(Icons.arrow_back, color: Colors.white),
              onPressed: () => Navigator.pop(context),
            ),
          ),
          CircleAvatar(
            radius: 40,
            backgroundColor: Colors.grey[300],
            child: Icon(Icons.person, size: 40, color: Colors.grey[700]),
          ),
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              children: [
                // Nama
                TextField(
                  controller: nameController,
                  enabled: isEditing,
                  decoration: InputDecoration(
                    labelText: "Nama Lengkap",
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),

                // Nomor HP
                TextField(
                  controller: phoneController,
                  enabled: isEditing,
                  decoration: InputDecoration(
                    labelText: "No HP",
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 12),

                // Password
                TextField(
                  controller: passwordController,
                  obscureText: true,
                  enabled: isEditing,
                  decoration: InputDecoration(
                    labelText: "Password",
                    border: OutlineInputBorder(),
                  ),
                ),
                const SizedBox(height: 20),

                // Tombol Edit Profil
                ElevatedButton.icon(
                  onPressed: () {
                    setState(() {
                      isEditing = !isEditing;
                    });
                  },
                  icon: Icon(Icons.edit),
                  label: Text(isEditing ? "Simpan" : "Edit Profil"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF2E5E39),
                    minimumSize: Size(double.infinity, 48),
                  ),
                ),
                const SizedBox(height: 12),

                // Tombol Logout
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.pop(context); // atau navigasi ke login
                  },
                  icon: Icon(Icons.logout),
                  label: Text("Logout"),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Color(0xFF2E5E39),
                    minimumSize: Size(double.infinity, 48),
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
