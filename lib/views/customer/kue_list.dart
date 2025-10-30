import 'package:flutter/material.dart';
import 'package:flutter_project/db/database_helper.dart';
import 'package:flutter_project/model/kue_model.dart';
import 'package:flutter_project/views/customer/transaksi_add_page.dart';

class KueListUserPage extends StatefulWidget {
  final int idUser;
  const KueListUserPage({super.key, required this.idUser});

  @override
  State<KueListUserPage> createState() => _KueListUserPageState();
}

class _KueListUserPageState extends State<KueListUserPage> {
  late Future<List<KueModel>> _listKue;

  @override
  void initState() {
    super.initState();
    _listKue = DatabaseHelper.instance.getAllKue();
  }

  Future<void> _refreshKue() async {
    setState(() {
      _listKue = DatabaseHelper.instance.getAllKue();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Daftar Kue"),
        backgroundColor: Colors.blue.shade800,
        foregroundColor: Colors.white,
      ),
      body: FutureBuilder<List<KueModel>>(
        future: _listKue,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("Terjadi kesalahan: ${snapshot.error}"));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("Belum ada data kue."));
          }

          final kueList = snapshot.data!;
          return RefreshIndicator(
            onRefresh: _refreshKue,
            child: ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: kueList.length,
              itemBuilder: (context, index) {
                final kue = kueList[index];
                return Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 3,
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  child: ListTile(
                    leading: const Icon(Icons.cake, color: Colors.orange, size: 32),
                    title: Text(
                      kue.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                    subtitle: Text("Harga: Rp ${kue.price.toStringAsFixed(0)}"),
                    trailing: ElevatedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => TransaksiAddPage(idpel: widget.idUser)),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green.shade600,
                      ),
                      child: const Text("Beli"),
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
