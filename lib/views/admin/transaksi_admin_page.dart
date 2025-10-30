import 'package:flutter/material.dart';
import 'package:flutter_project/db/database_helper.dart';
import 'package:flutter_project/model/transaksi_model.dart';

class TransaksiAdminPage extends StatefulWidget {
  const TransaksiAdminPage({super.key});

  @override
  State<TransaksiAdminPage> createState() => _TransaksiAdminPageState();
}

class _TransaksiAdminPageState extends State<TransaksiAdminPage> {
  late Future<List<TransaksiModel>> _listTransaksi;
  final dbHelper = DatabaseHelper.instance;

  @override
  void initState() {
    super.initState();
    _refreshTransaksi();
  }

  void _refreshTransaksi() {
    setState(() {
      _listTransaksi = dbHelper.getAllTransaksi();
    });
  }

  void _updateStatus(TransaksiModel transaksi, String newStatus) async {
    await dbHelper.updateStatusTransaksi(transaksi.idtransak!, newStatus);
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Status diubah ke "$newStatus"')),
    );
    _refreshTransaksi();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Manajemen Transaksi')),
      body: FutureBuilder<List<TransaksiModel>>(
        future: _listTransaksi,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("Belum ada transaksi"));
          }

          final transaksiList = snapshot.data!;
          return ListView.builder(
            padding: const EdgeInsets.all(12),
            itemCount: transaksiList.length,
            itemBuilder: (context, index) {
              final trx = transaksiList[index];
              return Card(
                margin: const EdgeInsets.symmetric(vertical: 6),
                child: ListTile(
                  title: Text("ID Transaksi: ${trx.idtransak}"),
                  subtitle: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("ID Pelanggan: ${trx.idpel}"),
                      Text("ID Kue: ${trx.idkue}"),
                      Text("Total: Rp ${trx.totalprice.toStringAsFixed(0)}"),
                      Text("Status: ${trx.status}"),
                      Text("Lokasi: ${trx.latitude}, ${trx.longitude}"),
                    ],
                  ),
                  trailing: PopupMenuButton<String>(
                    onSelected: (status) => _updateStatus(trx, status),
                    itemBuilder: (context) => const [
                      PopupMenuItem(value: "Menunggu Konfirmasi", child: Text("Menunggu Konfirmasi")),
                      PopupMenuItem(value: "Pesanan Batal", child: Text("Pesanan Batal")),
                      PopupMenuItem(value: "Selesai", child: Text("Selesai")),
                    ],
                    child: const Icon(Icons.edit),
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
