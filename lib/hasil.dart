import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:xoul/beranda.dart';

class ResultPage extends StatefulWidget {
  const ResultPage({super.key});

  @override
  State<ResultPage> createState() => _ResultPageState();
}

class _ResultPageState extends State<ResultPage> {
  final List<Map<String, String>> _dataList = [];

  void _openForm({Map<String, String>? data, int? index}) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => SecondPage(dataEdit: data),
      ),
    );

    if (result != null && result is Map<String, String>) {
      setState(() {
        if (index != null) {
          _dataList[index] = result;
        } else {
          _dataList.add(result);
        }
      });
    }
  }

  // Fungsi Hapus Data
  void _deleteData(int index) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text("Delete Data?", style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
        content: Text("Are you sure?", style: GoogleFonts.poppins()),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.redAccent),
            onPressed: () {
              setState(() {
                _dataList.removeAt(index);
              });
              Navigator.pop(ctx);
            },
            child: const Text("Delete"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final secondaryColor = Theme.of(context).colorScheme.secondary;

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: const Text('Data List'),
        backgroundColor: Colors.transparent,
        elevation: 0,
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF0D47A1), Color(0xFF42A5F5)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
             borderRadius: BorderRadius.only(
              bottomLeft: Radius.circular(25),
              bottomRight: Radius.circular(25),
            ),
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openForm(),
        backgroundColor: secondaryColor,
        child: const Icon(Icons.add, size: 30),
      ),
      body: _dataList.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.folder_off_outlined, size: 80, color: Colors.blue[200]),
                  const SizedBox(height: 10),
                  Text("No data available.", style: GoogleFonts.poppins(color: Colors.blueGrey)),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 110, 16, 80),
              itemCount: _dataList.length,
              itemBuilder: (context, index) {
                final data = _dataList[index];

                return Card(
                  elevation: 4,
                  margin: const EdgeInsets.only(bottom: 16),
                  color: Colors.white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Icon(Icons.verified_user_outlined, size: 30, color: Theme.of(context).primaryColor),
                                const SizedBox(width: 10),
                                Text(
                                  data['nama'] ?? '-',
                                  style: GoogleFonts.poppins(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                    color: Theme.of(context).primaryColor,
                                  ),
                                ),
                              ],
                            ),
                            // AKSI: EDIT & HAPUS
                            Row(
                              children: [
                                IconButton(
                                  icon: const Icon(Icons.edit, color: Colors.orange),
                                  onPressed: () => _openForm(data: data, index: index),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.delete, color: Colors.red),
                                  onPressed: () => _deleteData(index),
                                ),
                              ],
                            )
                          ],
                        ),
                        Divider(thickness: 1, height: 20, color: Colors.blue.shade100),
                        
                        _buildDataRow(context, Icons.badge_outlined, "NPM", data['npm']!),
                        _buildDataRow(context, Icons.school_outlined, "Major", data['prodi']!),
                        _buildDataRow(context, Icons.class_outlined, "Class", data['kelas']!),
                        _buildDataRow(context, Icons.wc_outlined, "Gender", data['jenisKelamin']!),
                        _buildDataRow(context, Icons.home_outlined, "Addr", data['alamat']!),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }

  Widget _buildDataRow(BuildContext context, IconData icon, String label, String value) {
    final secondaryColor = Theme.of(context).colorScheme.secondary;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: secondaryColor, size: 18),
          const SizedBox(width: 10),
          SizedBox(
            width: 60,
            child: Text(
              label,
              style: GoogleFonts.poppins(fontWeight: FontWeight.w600, color: Colors.blueGrey.shade700, fontSize: 13),
            ),
          ),
          Text(":  ", style: GoogleFonts.poppins(color: Colors.blueGrey, fontSize: 13)),
          Expanded(
            child: Text(
              value,
              style: GoogleFonts.poppins(color: Colors.blueGrey.shade900, fontWeight: FontWeight.w500, fontSize: 13),
            ),
          ),
        ],
      ),
    );
  }
}