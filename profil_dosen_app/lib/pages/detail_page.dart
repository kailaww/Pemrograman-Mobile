import 'package:flutter/material.dart';
import '../models/dosen_model.dart';

class DetailPage extends StatelessWidget {
  final Dosen dosen;

  const DetailPage({super.key, required this.dosen});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.red[50],
      body: CustomScrollView(
        slivers: [
          SliverAppBar(
            expandedHeight: 250.0,
            pinned: true,
            backgroundColor: Colors.red[700],
            flexibleSpace: FlexibleSpaceBar(
              title: Text(
                dosen.nama,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              background: Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Colors.red[800]!,
                      Colors.red[600]!,
                      Colors.red[400]!,
                    ],
                  ),
                ),
                child: Icon(
                  Icons.person,
                  size: 80,
                  color: Colors.white.withOpacity(0.8),
                ),
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Card Informasi Pribadi
                  _buildInfoCard(
                    title: 'Informasi Pribadi',
                    children: [
                      _buildInfoItem('NIP', dosen.nip, Icons.badge),
                      _buildInfoItem('Email', dosen.email, Icons.email),
                      _buildInfoItem('Jabatan', dosen.jabatan, Icons.work),
                      _buildInfoItem('Bidang Keahlian', dosen.bidang, Icons.science),
                    ],
                  ),
                  
                  SizedBox(height: 16),
                  
                  // Card Pendidikan
                  _buildInfoCard(
                    title: 'Pendidikan',
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 8),
                        child: Row(
                          children: [
                            Icon(Icons.school, color: Colors.red[700], size: 20),
                            SizedBox(width: 12),
                            Expanded(
                              child: Text(
                                dosen.pendidikan,
                                style: TextStyle(
                                  fontSize: 14,
                                  color: Colors.red[800],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  
                  SizedBox(height: 16),
                  
                  // Card Mata Kuliah
                  _buildInfoCard(
                    title: 'Mata Kuliah yang Diampu',
                    children: [
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: dosen.mataKuliah.map((mk) {
                          return Chip(
                            label: Text(
                              mk,
                              style: TextStyle(
                                color: Colors.white,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            backgroundColor: Colors.red[700],
                            padding: EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                  
                  SizedBox(height: 16),
                  
                  // Card Deskripsi
                  _buildInfoCard(
                    title: 'Deskripsi',
                    children: [
                      Container(
                        padding: EdgeInsets.all(12),
                        decoration: BoxDecoration(
                          color: Colors.red[100],
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          dosen.deskripsi,
                          style: TextStyle(
                            fontSize: 14,
                            height: 1.5,
                            color: Colors.red[900],
                          ),
                          textAlign: TextAlign.justify,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.pop(context);
        },
        backgroundColor: Colors.red[700],
        foregroundColor: Colors.white,
        child: Icon(Icons.arrow_back),
        elevation: 4,
      ),
    );
  }

  Widget _buildInfoCard({required String title, required List<Widget> children}) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: Colors.red[100]!, width: 1),
      ),
      color: Colors.white,
      child: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 4,
                  height: 20,
                  decoration: BoxDecoration(
                    color: Colors.red[700],
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                SizedBox(width: 12),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.red[800],
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),
            ...children,
          ],
        ),
      ),
    );
  }

  Widget _buildInfoItem(String label, String value, IconData icon) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            color: Colors.red[700],
            size: 20,
          ),
          SizedBox(width: 12),
          SizedBox(
            width: 120,
            child: Text(
              '$label:',
              style: TextStyle(
                fontWeight: FontWeight.w500,
                color: Colors.red[700],
              ),
            ),
          ),
          SizedBox(width: 8),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                fontSize: 14,
                color: Colors.red[800],
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }
}