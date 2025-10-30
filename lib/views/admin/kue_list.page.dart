import 'package:flutter/material.dart';
import 'package:flutter_project/db/database_helper.dart';
import 'package:flutter_project/model/kue_model.dart';
import 'kue_add_page.dart';
import 'kue_edit_page.dart';

class KueListPage extends StatefulWidget {
  const KueListPage({super.key});

  @override
  State<KueListPage> createState() => _KueListPageState();
}

class _KueListPageState extends State<KueListPage> {
  List<KueModel> _kueList = [];

  @override
  void initState() {
    super.initState();
    _loadKue();
  }

  Future<void> _loadKue() async {
    final db = await DatabaseHelper.instance.database;
    final result = await db.query('kue');
    setState(() {
      _kueList = result.map((e) => KueModel.fromMap(e)).toList();
    });
  }

  Future<void> _deleteKue(int id) async {
    final db = await DatabaseHelper.instance.database;
    await db.delete('kue', where: 'idkue = ?', whereArgs: [id]);
    _loadKue();
  }

  Future<void> _confirmDeleteKue(BuildContext context, int id) async {
    final shouldDelete = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text('Hapus Kue'),
        content: Text('Apakah kamu yakin ingin menghapus kue ini?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: Text('Batal'),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: Text('Hapus'),
          ),
        ],
      ),
    );

    if (shouldDelete ?? false) {
      _deleteKue(id);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Kelola Data Kue'),
        backgroundColor: Colors.orange.shade700,
        foregroundColor: Colors.white,
      ),
      body: _kueList.isEmpty
          ? const Center(child: Text('Belum ada data kue'))
          : ListView.builder(
              itemCount: _kueList.length,
              itemBuilder: (context, index) {
                final kue = _kueList[index];
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 6,
                  ),
                  child: ListTile(
                    title: Text(kue.name),
                    subtitle: Text('Harga: Rp${kue.price.toStringAsFixed(0)}'),
                    trailing: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          icon: const Icon(Icons.edit, color: Colors.blue),
                          onPressed: () async {
                            await Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => KueEditPage(kue: kue),
                              ),
                            );
                            _loadKue();
                          },
                        ),
                        IconButton(
                          icon: const Icon(Icons.delete, color: Colors.red),
                          onPressed: () =>
                              _confirmDeleteKue(context, kue.idkue!),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: Colors.orange.shade700,
        onPressed: () async {
          await Navigator.push(
            context,
            MaterialPageRoute(builder: (_) => const KueAddPage()),
          );
          _loadKue();
        },
        child: const Icon(Icons.add),
      ),
    );
  }
}
