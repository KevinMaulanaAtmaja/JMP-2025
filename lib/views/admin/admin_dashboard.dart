import 'package:flutter/material.dart';
import 'package:flutter_project/views/admin/kue_list.page.dart';
import 'package:flutter_project/views/admin/transaksi_admin_page.dart';
import 'package:flutter_project/views/login_page.dart';

class AdminDashboardPage extends StatelessWidget {
  String name;

  AdminDashboardPage({required this.name, super.key});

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
  Widget build(context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Bakerie"),
        actions: [
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () => confirmLogout(context),
          ),
        ],
      ),
      body: Center(
        child: Column(
          children: [
            Text('Selamat Datang $name!'),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => KueListPage()),
                );
              },
              child: Text("Kue Admin"),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => const TransaksiAdminPage()),
                );
              },
              child: const Text("Kelola Transaksi"),
            ),
          ],
        ),
      ),
    );
  }
}
