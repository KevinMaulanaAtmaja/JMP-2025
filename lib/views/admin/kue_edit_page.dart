import 'package:flutter/material.dart';
import 'package:flutter_project/db/database_helper.dart';
import 'package:flutter_project/model/kue_model.dart';

class KueEditPage extends StatefulWidget {
  final KueModel kue;
  const KueEditPage({super.key, required this.kue});

  @override
  State<KueEditPage> createState() => _KueEditPageState();
}

class _KueEditPageState extends State<KueEditPage> {
  final _formKey = GlobalKey<FormState>();
  late TextEditingController _nameController;
  late TextEditingController _priceController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.kue.name);
    _priceController = TextEditingController(text: widget.kue.price.toString());
  }

  Future<void> _updateKue() async {
    if (_formKey.currentState!.validate()) {
      final updatedKue = KueModel(
        idkue: widget.kue.idkue,
        name: _nameController.text,
        price: double.tryParse(_priceController.text) ?? 0,
      );

      final db = await DatabaseHelper.instance.database;
      await db.update(
        'kue',
        updatedKue.toMap(),
        where: 'idkue = ?',
        whereArgs: [widget.kue.idkue],
      );

      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Data kue berhasil diperbarui')),
      );

      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Edit Kue'),
        backgroundColor: Colors.orange.shade700,
        foregroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Nama Kue',
                  border: OutlineInputBorder(),
                ),
                validator: (value) =>
                value == null || value.isEmpty ? 'Nama tidak boleh kosong' : null,
              ),
              const SizedBox(height: 15),
              TextFormField(
                controller: _priceController,
                decoration: const InputDecoration(
                  labelText: 'Harga',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                validator: (value) =>
                value == null || value.isEmpty ? 'Harga tidak boleh kosong' : null,
              ),
              const SizedBox(height: 30),
              ElevatedButton(
                onPressed: _updateKue,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.orange.shade700,
                ),
                child: const Text('Update'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
