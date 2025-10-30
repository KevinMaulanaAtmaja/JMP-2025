import 'package:flutter/material.dart';
import 'package:flutter_project/db/database_helper.dart';
import 'package:flutter_project/model/transaksi_model.dart';
import 'package:flutter_project/views/customer/struk_page.dart';

class TransaksiUserPage extends StatefulWidget {
  final int idUser;
  const TransaksiUserPage({super.key, required this.idUser});

  @override
  State<TransaksiUserPage> createState() => _TransaksiUserPageState();
}

class _TransaksiUserPageState extends State<TransaksiUserPage> {
  final dbHelper = DatabaseHelper.instance;
  late Future<List<TransaksiModel>> _listTransaksi;

  @override
  void initState() {
    super.initState();
    _listTransaksi = dbHelper.getTransaksiByUser(widget.idUser);
  }

  Future<void> _refresh() async {
    setState(() {
      _listTransaksi = dbHelper.getTransaksiByUser(widget.idUser);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Transaksi Saya")),
      body: FutureBuilder<List<TransaksiModel>>(
        future: _listTransaksi,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("Belum ada transaksi."));
          }

          final transaksiList = snapshot.data!;
          return RefreshIndicator(
            onRefresh: _refresh,
            child: ListView.builder(
              itemCount: transaksiList.length,
              itemBuilder: (context, index) {
                final trx = transaksiList[index];
                return Card(
                  margin: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  child: ListTile(
                    title: Text("ID Transaksi: ${trx.idtransak}"),
                    subtitle: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Total: Rp ${trx.totalprice.toStringAsFixed(0)}"),
                        Text("Status: ${trx.status}"),
                      ],
                    ),
                    trailing: IconButton(
                      icon: const Icon(Icons.receipt_long, color: Colors.blue),
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => StrukPage(transaksi: trx),
                          ),
                        );
                      },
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
