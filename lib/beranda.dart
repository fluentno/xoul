import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class SecondPage extends StatefulWidget {
  final Map<String, String>? dataEdit;

  const SecondPage({super.key, this.dataEdit});

  @override
  State<SecondPage> createState() => _SecondPageState();
}

class _SecondPageState extends State<SecondPage> {
  final TextEditingController _namaController = TextEditingController();
  final TextEditingController _alamatController = TextEditingController();
  final TextEditingController _npmController = TextEditingController();

  final List<String> _prodiList = [
    'Computer Science',
    'Mechanical Engineering',
    'Civil Engineering',
    'Architecture'
  ];
  String? _selectedProdi;

  final List<String> _kelasList = ['A', 'B', 'C', 'D', 'E'];
  String? _selectedKelas;

  String _jenisKelamin = 'Male';

  @override
  void initState() {
    super.initState();
    if (widget.dataEdit != null) {
      _namaController.text = widget.dataEdit!['nama']!;
      _npmController.text = widget.dataEdit!['npm']!;
      _alamatController.text = widget.dataEdit!['alamat']!;

      if (_prodiList.contains(widget.dataEdit!['prodi'])) {
        _selectedProdi = widget.dataEdit!['prodi'];
      }
      if (_kelasList.contains(widget.dataEdit!['kelas'])) {
        _selectedKelas = widget.dataEdit!['kelas'];
      }
      _jenisKelamin = widget.dataEdit!['jenisKelamin']!;
    }
  }

  @override
  void dispose() {
    _namaController.dispose();
    _alamatController.dispose();
    _npmController.dispose();
    super.dispose();
  }

  void _submitData() {
    final nama = _namaController.text.trim();
    final alamat = _alamatController.text.trim();
    final npm = _npmController.text.trim();
    final prodi = _selectedProdi ?? '-';
    final kelas = _selectedKelas ?? '-';
    final jk = _jenisKelamin;

    if (nama.isEmpty || npm.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content:
              Text('All fields are required!', style: GoogleFonts.poppins()),
          backgroundColor: Colors.redAccent,
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    final Map<String, String> dataMahasiswa = {
      'nama': nama,
      'npm': npm,
      'alamat': alamat,
      'prodi': prodi,
      'kelas': kelas,
      'jenisKelamin': jk,
    };

    Navigator.pop(context, dataMahasiswa);
  }

  InputDecoration _buildInputDecoration(
      BuildContext context, String label, IconData icon) {
    final primaryColor = Theme.of(context).primaryColor;
    return InputDecoration(
      labelText: label,
      labelStyle: GoogleFonts.poppins(color: Colors.blueGrey),
      prefixIcon: Icon(icon, color: primaryColor),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(15.0)),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15.0),
        borderSide: BorderSide(color: Colors.blue.shade100),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15.0),
        borderSide: BorderSide(color: primaryColor, width: 2),
      ),
      filled: true,
      fillColor: Colors.white,
    );
  }

  @override
  Widget build(BuildContext context) {
    final primaryColor = Theme.of(context).primaryColor;
    final isEdit = widget.dataEdit != null; // Cek status edit

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        // Judul berubah sesuai mode
        title: Text(isEdit ? 'Edit Data' : 'Register Yourself'),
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
      body: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(16, 110, 16, 24),
        child: Card(
          elevation: 4,
          color: Colors.white,
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Center(
                    child: Text(
                        isEdit
                            ? "Update Information"
                            : "Fill in your personal information",
                        style: GoogleFonts.poppins(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: primaryColor))),
                const SizedBox(height: 20),
                TextField(
                  controller: _namaController,
                  decoration:
                      _buildInputDecoration(context, 'Full Name', Icons.person),
                  style: GoogleFonts.poppins(),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _npmController,
                  decoration:
                      _buildInputDecoration(context, 'NPM', Icons.numbers),
                  keyboardType: TextInputType.number,
                  style: GoogleFonts.poppins(),
                ),
                const SizedBox(height: 16),
                TextField(
                  controller: _alamatController,
                  decoration:
                      _buildInputDecoration(context, 'Address', Icons.home),
                  maxLines: 2,
                  style: GoogleFonts.poppins(),
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  isExpanded: true,
                  hint: Text('Choose your major', style: GoogleFonts.poppins()),
                  value: _selectedProdi, // Kembali ke standar 'value'
                  items: _prodiList
                      .map((p) => DropdownMenuItem(
                          value: p, child: Text(p, style: GoogleFonts.poppins())))
                      .toList(),
                  onChanged: (v) => setState(() => _selectedProdi = v),
                  decoration:
                      _buildInputDecoration(context, 'Major', Icons.school),
                ),
                const SizedBox(height: 16),
                DropdownButtonFormField<String>(
                  isExpanded: true,
                  hint: Text('Select Class', style: GoogleFonts.poppins()),
                  value: _selectedKelas, // Kembali ke standar 'value'
                  items: _kelasList
                      .map((k) => DropdownMenuItem(
                          value: k, child: Text(k, style: GoogleFonts.poppins())))
                      .toList(),
                  onChanged: (v) => setState(() => _selectedKelas = v),
                  decoration: _buildInputDecoration(
                      context, 'Class', Icons.meeting_room_outlined),
                ),
                const SizedBox(height: 20),
                Text('Gender:',
                    style: GoogleFonts.poppins(
                        fontWeight: FontWeight.bold, color: Colors.blueGrey)),

                Row(
                  children: [
                    Radio<String>(
                      value: 'Male',
                      groupValue: _jenisKelamin,
                      activeColor: primaryColor,
                      onChanged: (val) {
                        setState(() {
                          _jenisKelamin = val!;
                        });
                      },
                    ),
                    Text('Male', style: GoogleFonts.poppins()),
                    const SizedBox(width: 20),
                    Radio<String>(
                      value: 'Female',
                      groupValue: _jenisKelamin,
                      activeColor: primaryColor,
                      onChanged: (val) {
                        setState(() {
                          _jenisKelamin = val!;
                        });
                      },
                    ),
                    Text('Female', style: GoogleFonts.poppins()),
                  ],
                ),
                // -----------------------------------------------

                const SizedBox(height: 30),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton.icon(
                    onPressed: _submitData,
                    icon: Icon(
                        isEdit ? Icons.save_as : Icons.check_circle_outline),
                    label: Text(isEdit ? 'UPDATE DATA' : 'SUBMIT'),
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