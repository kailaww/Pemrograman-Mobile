import 'package:flutter/material.dart';
import 'model/feedback_item.dart';

class FeedbackFormPage extends StatefulWidget {
  final Function(FeedbackItem) onFeedbackSubmitted;

  const FeedbackFormPage({super.key, required this.onFeedbackSubmitted});

  @override
  State<FeedbackFormPage> createState() => _FeedbackFormPageState();
}

class _FeedbackFormPageState extends State<FeedbackFormPage> {
  final _formKey = GlobalKey<FormState>();
  
  // Form fields
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _nimController = TextEditingController();
  final TextEditingController _messageController = TextEditingController();
  
  String _selectedFaculty = 'Fakultas Sains dan Teknologi';
  final List<String> _selectedFacilities = [];
  double _satisfactionValue = 3.0;
  String _selectedFeedbackType = 'Saran';
  bool _agreedToTerms = false;

  final List<String> _faculties = [
    'Fakultas Sains dan Teknologi',
    'Fakultas Ekonomi dan Bisnis',
    'Fakultas Ilmu Sosial dan Politik',
    'Fakultas Hukum',
    'Fakultas Tarbiyah dan Keguruan',
  ];

  final List<String> _facilityOptions = [
    'Perpustakaan',
    'Laboratorium',
    'Ruang Kelas',
    'WiFi Kampus',
    'Kantin',
    'Parkir',
    'Olahraga',
  ];

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      if (!_agreedToTerms) {
        showDialog(
          context: context,
          builder: (context) => AlertDialog(
            title: const Text('Konfirmasi'),
            content: const Text('Anda harus menyetujui syarat dan ketentuan untuk melanjutkan.'),
            actions: [
              TextButton(
                onPressed: () => Navigator.pop(context),
                child: const Text('OK'),
              ),
            ],
          ),
        );
        return;
      }

      final feedback = FeedbackItem(
        name: _nameController.text,
        nim: _nimController.text,
        faculty: _selectedFaculty,
        facilities: _selectedFacilities,
        satisfaction: _satisfactionValue,
        feedbackType: _selectedFeedbackType,
        additionalMessage: _messageController.text,
        agreedToTerms: _agreedToTerms,
      );

      widget.onFeedbackSubmitted(feedback);
      
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Feedback berhasil disimpan!'),
          backgroundColor: Colors.green,
        ),
      );
      
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Form Feedback'),
        backgroundColor: Theme.of(context).colorScheme.primary,
        foregroundColor: Theme.of(context).colorScheme.onPrimary,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _nameController,
                decoration: const InputDecoration(
                  labelText: 'Nama Mahasiswa',
                  border: OutlineInputBorder(),
                ),
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Nama harus diisi';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _nimController,
                decoration: const InputDecoration(
                  labelText: 'NIM',
                  border: OutlineInputBorder(),
                ),
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'NIM harus diisi';
                  }
                  if (!RegExp(r'^\d+$').hasMatch(value)) {
                    return 'NIM harus berupa angka';
                  }
                  return null;
                },
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: _selectedFaculty,
                decoration: const InputDecoration(
                  labelText: 'Fakultas',
                  border: OutlineInputBorder(),
                ),
                items: _faculties.map((faculty) {
                  return DropdownMenuItem(
                    value: faculty,
                    child: Text(faculty),
                  );
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedFaculty = value!;
                  });
                },
              ),
              const SizedBox(height: 16),
              const Text(
                'Fasilitas yang Dinilai:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              ..._facilityOptions.map((facility) {
                return CheckboxListTile(
                  title: Text(facility),
                  value: _selectedFacilities.contains(facility),
                  onChanged: (bool? value) {
                    setState(() {
                      if (value == true) {
                        _selectedFacilities.add(facility);
                      } else {
                        _selectedFacilities.remove(facility);
                      }
                    });
                  },
                );
              }),
              const SizedBox(height: 16),
              Text(
                'Nilai Kepuasan: ${_satisfactionValue.toStringAsFixed(1)}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              Slider(
                value: _satisfactionValue,
                min: 1,
                max: 5,
                divisions: 4,
                label: _satisfactionValue.toStringAsFixed(1),
                onChanged: (value) {
                  setState(() {
                    _satisfactionValue = value;
                  });
                },
              ),
              const SizedBox(height: 16),
              const Text(
                'Jenis Feedback:',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              ...['Saran', 'Keluhan', 'Apresiasi'].map((type) {
                return RadioListTile<String>(
                  title: Text(type),
                  value: type,
                  // ignore: deprecated_member_use
                  groupValue: _selectedFeedbackType,
                  // ignore: deprecated_member_use
                  onChanged: (value) {
                    setState(() {
                      _selectedFeedbackType = value!;
                    });
                  },
                );
              }),
              const SizedBox(height: 16),
              TextFormField(
                controller: _messageController,
                decoration: const InputDecoration(
                  labelText: 'Pesan Tambahan',
                  border: OutlineInputBorder(),
                  hintText: 'Tulis pesan tambahan disini...',
                ),
                maxLines: 3,
              ),
              const SizedBox(height: 16),
              SwitchListTile(
                title: const Text('Saya setuju dengan syarat dan ketentuan'),
                value: _agreedToTerms,
                onChanged: (value) {
                  setState(() {
                    _agreedToTerms = value;
                  });
                },
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: _submitForm,
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.yellow,
                  foregroundColor: Colors.black,
                  minimumSize: const Size(double.infinity, 50),
                ),
                child: const Text('Simpan Feedback'),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _nameController.dispose();
    _nimController.dispose();
    _messageController.dispose();
    super.dispose();
  }
}