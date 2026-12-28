class Profil {
  final String nama;
  final List<String> minat;
  Profil(this.nama, this.minat);
  String sapa() => 'Halo, $nama!';
}

void main() {
  final profil1 = Profil('Elma', ['Data Analytics', 'Business']);
  final profil2 = Profil('Nara', ['UI Design', 'Mobile']);

  print(profil1.sapa());
  print(profil1.minat);

  print(profil2.sapa());
  print(profil2.minat);
}
