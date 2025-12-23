import 'package:flutter/material.dart';
import '../models/dosen_model.dart';
import '../widgets/dosen_card.dart';
import 'detail_page.dart';

class HomePage extends StatelessWidget {
  final List<Dosen> listDosen = [
    Dosen(
      id: '1',
      nama: 'AHMAD NASUKHA, S.Hum., M.S.I.',
      nip: '198807222022031001',
      email: '-',
      jabatan: 'Dosen Tetap',
      bidang: 'Sistem Informasi',
      foto: 'assets/ahmad.jpg',
      deskripsi: 'Spesialis dalam bidang pemograman mobile dan pakar dalam bidanng AI.',
      pendidikan: 'S2 - Magister Sistem Informasi',
      mataKuliah: ['pemograman mobile'],
    ),
    Dosen(
      id: '2',
      nama: 'DILA NURLAILA, M.Kom',
      nip: '1571015201960020',
      email: '-',
      jabatan: 'Dosen Terbang',
      bidang: 'Sistem Informasi',
      foto: 'assets/siti.jpg',
      deskripsi: 'Pakar dalam bidang pemograman perangkat lunak.',
      pendidikan: 'S2 - Magister Komputer',
      mataKuliah: ['Rekayasa Perangkat Lunak'],
    ),
    Dosen(
      id: '3',
      nama: 'POL METRA, M.Kom',
      nip: '19910615010122045',
      email: '-',
      jabatan: 'Dosen Terbang',
      bidang: 'Sistem Informasi',
      foto: 'assets/budi.jpg',
      deskripsi: 'Ahli dalam Multimedia.',
      pendidikan: 'S2 - Magister Komputer',
      mataKuliah: ['Multimedia'],
    ),
  ];

   HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Profil Dosen',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
        backgroundColor: Colors.red[700],
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.white),
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Colors.red[700]!,
              Colors.red[500]!,
              Colors.red[300]!,
            ],
          ),
        ),
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(16.0),
              child: Text(
                'Daftar Dosen UIN STS JAMBI',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
                textAlign: TextAlign.center,
              ),
            ),
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.red[50],
                  borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(30),
                    topRight: Radius.circular(30),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.red[100]!,
                      blurRadius: 10,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: ListView.builder(
                  padding: EdgeInsets.all(16),
                  itemCount: listDosen.length,
                  itemBuilder: (context, index) {
                    return DosenCard(
                      dosen: listDosen[index],
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => DetailPage(dosen: listDosen[index]),
                          ),
                        );
                      },
                    );
                  },
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}