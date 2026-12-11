import 'package:flutter/material.dart';

import '../modeli/stavka.dart';
import '../widgeti/prikaz_stavke.dart';
import 'ekran_obrasca.dart';

class EkranPopisa extends StatefulWidget {
  const EkranPopisa({super.key});

  @override
  State<EkranPopisa> createState() => _EkranPopisaState();
}

class _EkranPopisaState extends State<EkranPopisa> {
  final List<Knjiga> _knjige = [
    const Knjiga(
      id: '1',
      naslov: 'Prokleta avlija',
      autor: 'Ivo Andrić',
      brojStranica: 120,
      zanr: 'Roman',
      procitana: true,
      omiljena: true,
    ),
    const Knjiga(
      id: '2',
      naslov: 'Kratka povijest vremena',
      autor: 'Stephen Hawking',
      brojStranica: 256,
      zanr: 'Stručna literatura',
      procitana: false,
      omiljena: false,
    ),
  ];

  int get _procitano => _knjige.where((k) => k.procitana).length;

  // Otvara obrazac; ako je index zadan, uređuje se postojeća knjiga.
  Future<void> _otvoriObrazac({int? index}) async {
    final Knjiga? stara = index == null ? null : _knjige[index];

    final rezultat = await Navigator.push<Knjiga>(
      context,
      MaterialPageRoute(builder: (context) => EkranObrasca(knjiga: stara)),
    );
    if (rezultat == null) return;

    setState(() {
      if (index == null) {
        _knjige.insert(0, rezultat);
      } else {
        _knjige[index] = rezultat;
      }
    });
  }

  void _promijeniStatus(int index) {
    final k = _knjige[index];
    setState(() {
      _knjige[index] = Knjiga(
        id: k.id,
        naslov: k.naslov,
        autor: k.autor,
        brojStranica: k.brojStranica,
        zanr: k.zanr,
        procitana: !k.procitana,
        omiljena: k.omiljena,
      );
    });
  }

  void _promijeniOmiljenu(int index) {
    final k = _knjige[index];
    setState(() {
      _knjige[index] = Knjiga(
        id: k.id,
        naslov: k.naslov,
        autor: k.autor,
        brojStranica: k.brojStranica,
        zanr: k.zanr,
        procitana: k.procitana,
        omiljena: !k.omiljena,
      );
    });
  }

  void _obrisi(int index) {
    final obrisana = _knjige[index];
    setState(() {
      _knjige.removeAt(index);
    });

    ScaffoldMessenger.of(context).clearSnackBars();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Obrisano: ${obrisana.naslov}'),
        action: SnackBarAction(
          label: 'Poništi',
          onPressed: () {
            setState(() {
              _knjige.insert(index, obrisana);
            });
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Moje knjige – Pročitano: $_procitano / ${_knjige.length}'),
      ),
      body: ListView.builder(
        itemCount: _knjige.length,
        itemBuilder: (context, index) {
          final knjiga = _knjige[index];
          return Dismissible(
            key: ValueKey(knjiga.id),
            background: Container(
              color: Colors.red,
              alignment: Alignment.centerLeft,
              padding: const EdgeInsets.only(left: 24),
              child: const Icon(Icons.delete, color: Colors.white),
            ),
            secondaryBackground: Container(
              color: Colors.red,
              alignment: Alignment.centerRight,
              padding: const EdgeInsets.only(right: 24),
              child: const Icon(Icons.delete, color: Colors.white),
            ),
            onDismissed: (smjer) => _obrisi(index),
            child: PrikazStavke(
              knjiga: knjiga,
              onPromijeniStatus: () => _promijeniStatus(index),
              onUredi: () => _otvoriObrazac(index: index),
              onPromijeniOmiljenu: () => _promijeniOmiljenu(index),
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _otvoriObrazac(),
        child: const Icon(Icons.add),
      ),
    );
  }
}