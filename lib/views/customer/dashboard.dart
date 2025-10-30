import 'package:flutter/material.dart';
import 'package:flutter_project/views/customer/kue_list.dart';
import 'package:flutter_project/views/customer/transaksi_user_page.dart';
import 'package:flutter_project/views/login_page.dart';

class DashboardPage extends StatelessWidget {
  final String name;
  final int idUser;

  const DashboardPage({super.key, required this.name, required this.idUser});


  Future<void> confirmLogout(BuildContext context) async {
    final shouldLogout = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Logout'),
        content: Text('Apakah kamu yakin ingin logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text('Batal'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text('Logout'),
          ),
        ],
      ),
    );

    if (shouldLogout ?? false) {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(builder: (_) => LoginPage()),
            (route) => false,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Dashboard"),
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () => confirmLogout(context),
          ),
        ],
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Selamat Datang $name!'),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => KueListUserPage(idUser: idUser),
                  ),
                );
              },
              child: const Text("Lihat Daftar Kue"),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => TransaksiUserPage(idUser: idUser),
                  ),
                );
              },
              child: const Text("Lihat Transaksi Saya"),
            ),
          ],
        ),
      ),
    );
  }
}
