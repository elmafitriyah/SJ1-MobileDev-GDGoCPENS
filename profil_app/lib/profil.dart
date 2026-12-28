import 'halo.dart';

class Profil {
  final String nama;
  final String programStudi;
  final int semester;
  final List<String> minat;

  const Profil({
    required this.nama,
    required this.programStudi,
    required this.semester,
    required this.minat,
  });

  String sapa() => buatSapaan(nama.split(' ').first);
}

const profilUtama = Profil(
<<<<<<< HEAD:lib/profil.dart
  nama: 'Wisam',
  programStudi: 'IT',
  semester: 5,
  minat: ['Mobile', 'Backend'],
=======
  nama: 'Elma',
  programStudi: 'Bisnis Digital',
  semester: 1,
  minat: ['Data Analytics', 'Business', 'Technology'],
>>>>>>> 3d97933 (Complete Study Jam 1 Mobile Flutter):profil_app/lib/profil.dart
);
