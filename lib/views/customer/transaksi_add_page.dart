import 'package:flutter/material.dart';
import 'package:flutter_project/views/customer/struk_page.dart';
import 'package:geolocator/geolocator.dart';
import 'package:flutter_project/db/database_helper.dart';
import 'package:flutter_project/model/kue_model.dart';
import 'package:flutter_project/model/transaksi_model.dart';

class TransaksiAddPage extends StatefulWidget {
  final int idpel;
  const TransaksiAddPage({super.key, required this.idpel});

  @override
  State<TransaksiAddPage> createState() => _TransaksiAddPageState();
}

class _TransaksiAddPageState extends State<TransaksiAddPage> {
  final dbHelper = DatabaseHelper.instance;

  List<KueModel> _listKue = [];
  KueModel? _selectedKue;
  double? _latitude;
  double? _longitude;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadKue();
  }

  Future<void> _loadKue() async {
    final data = await dbHelper.getAllKue();
    setState(() {
      _listKue = data;
      _isLoading = false;
    });
  }

  Future<void> _getLocation() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      await Geolocator.openLocationSettings();
      return;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Izin lokasi ditolak')),
        );
        return;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Izin lokasi ditolak permanen')),
      );
      return;
    }

    final position = await Geolocator.getCurrentPosition(
      desiredAccuracy: LocationAccuracy.high,
    );

    setState(() {
      _latitude = position.latitude;
      _longitude = position.longitude;
    });
  }

  Future<void> _simpanTransaksi() async {
    if (_selectedKue == null || _latitude == null || _longitude == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Pilih kue dan ambil lokasi dulu!')),
      );
      return;
    }

    final transaksi = TransaksiModel(
      idkue: _selectedKue!.idkue!,
      idpel: widget.idpel,
      status: 'Menunggu Konfirmasi',
      quantity: 1,
      tanggal: DateTime.now().toString(),
      totalprice: _selectedKue!.price,
      latitude: _latitude!,
      longitude: _longitude!,
    );

    await dbHelper.insertTransaksi(transaksi);

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => StrukPage(transaksi: transaksi),
      ),
    );


    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Transaksi berhasil disimpan')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Tambah Transaksi'),
        centerTitle: true,
      ),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Pilih Kue:', style: TextStyle(fontWeight: FontWeight.bold)),
            DropdownButton<KueModel>(
              isExpanded: true,
              value: _selectedKue,
              hint: const Text('Pilih kue...'),
              items: _listKue.map((kue) {
                return DropdownMenuItem<KueModel>(
                  value: kue,
                  child: Text('${kue.name} - Rp ${kue.price.toStringAsFixed(0)}'),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _selectedKue = value;
                });
              },
            ),
            const SizedBox(height: 20),
            ElevatedButton.icon(
              onPressed: _getLocation,
              icon: const Icon(Icons.location_on),
              label: const Text('Ambil Lokasi'),
            ),
            const SizedBox(height: 10),
            Text('Latitude: ${_latitude ?? "-"}'),
            Text('Longitude: ${_longitude ?? "-"}'),
            const SizedBox(height: 30),
            Center(
              child: ElevatedButton(
                onPressed: _simpanTransaksi,
                child: const Text('Simpan Transaksi'),
              ),
            )
          ],
        ),
      ),
    );
  }
}
