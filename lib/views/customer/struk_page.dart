import 'package:flutter/material.dart';
import 'package:flutter_project/model/transaksi_model.dart';

class StrukPage extends StatelessWidget {
  final TransaksiModel transaksi;

  const StrukPage({super.key, required this.transaksi});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Struk Transaksi'),
        backgroundColor: Colors.blue.shade800,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          elevation: 5,
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                  child: Text(
                    'STRUK PEMBELIAN KUE',
                    style: TextStyle(
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue.shade800,
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                Text('🧁 ID Transaksi : ${transaksi.idtransak ?? "-"}'),
                Text('👤 ID Pelanggan : ${transaksi.idpel}'),
                Text('🍰 ID Kue : ${transaksi.idkue}'),
                Text('📦 Jumlah : ${transaksi.quantity}'),
                Text('📅 Tanggal : ${transaksi.tanggal}'),
                Text('💰 Total Harga : Rp ${transaksi.totalprice.toStringAsFixed(0)}'),
                Text('📍 Lokasi :'),
                Text('   Latitude  : ${transaksi.latitude}'),
                Text('   Longitude : ${transaksi.longitude}'),
                Text('🧾 Status : ${transaksi.status}'),
                const SizedBox(height: 30),
                Center(
                  child: ElevatedButton.icon(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: const Icon(Icons.arrow_back),
                    label: const Text('Kembali'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue.shade800,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
