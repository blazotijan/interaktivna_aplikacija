const int minStranica = 1;
const int maxStranica = 5000;

String? validirajNaslov(String? vrijednost) {
  final tekst = vrijednost?.trim() ?? '';
  if (tekst.isEmpty) return 'Naslov je obavezan.';
  if (tekst.length < 2) return 'Naslov mora imati barem 2 znaka.';
  if (tekst.length > 100) return 'Naslov može imati najviše 100 znakova.';
  return null;
}

String? validirajAutora(String? vrijednost) {
  final tekst = vrijednost?.trim() ?? '';
  if (tekst.isEmpty) return 'Autor je obavezan.';
  if (tekst.length < 3) return 'Ime autora mora imati barem 3 znaka.';
  return null;
}

String? validirajStranice(String? vrijednost) {
  final tekst = vrijednost?.trim() ?? '';
  if (tekst.isEmpty) return 'Broj stranica je obavezan.';
  final broj = int.tryParse(tekst);
  if (broj == null) return 'Unesite cijeli broj.';
  if (broj < minStranica || broj > maxStranica) {
    return 'Broj stranica mora biti između $minStranica i $maxStranica.';
  }
  return null;
}
