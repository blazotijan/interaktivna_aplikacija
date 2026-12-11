const List<String> zanrovi = [
  'Roman',
  'Znanstvena fantastika',
  'Povijest',
  'Stručna literatura',
  'Poezija',
  'Ostalo',
];

class Knjiga {
  final String id;
  final String naslov;
  final String autor;
  final int brojStranica;
  final String zanr;
  final bool procitana;
  final bool omiljena;

  const Knjiga({
    required this.id,
    required this.naslov,
    required this.autor,
    required this.brojStranica,
    required this.zanr,
    required this.procitana,
    this.omiljena = false,
  });
}
