import 'package:flutter/material.dart';

import '../modeli/stavka.dart';

class PrikazStavke extends StatelessWidget {
  final Knjiga knjiga;
  final VoidCallback onPromijeniStatus;
  final VoidCallback onPromijeniOmiljenu;
  final VoidCallback onUredi;

  const PrikazStavke({
    super.key,
    required this.knjiga,
    required this.onPromijeniStatus,
    required this.onPromijeniOmiljenu,
    required this.onUredi,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
      child: ListTile(
        onTap: onPromijeniStatus,
        onLongPress: onUredi,
        leading: Checkbox(
          value: knjiga.procitana,
          onChanged: (_) => onPromijeniStatus(),
        ),
        title: Text(
          knjiga.naslov,
          style: TextStyle(
            decoration:
                knjiga.procitana ? TextDecoration.lineThrough : null,
          ),
        ),
        subtitle: Text(
          '${knjiga.autor} • ${knjiga.zanr} • ${knjiga.brojStranica} str.',
        ),
        trailing: IconButton(
          tooltip: knjiga.omiljena ? 'Ukloni iz omiljenih' : 'Dodaj u omiljene',
          icon: Icon(
            knjiga.omiljena ? Icons.favorite : Icons.favorite_border,
          ),
          color: knjiga.omiljena ? Colors.red : null,
          onPressed: onPromijeniOmiljenu,
        ),
      ),
    );
  }
}
