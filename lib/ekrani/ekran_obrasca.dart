import 'package:flutter/material.dart';

import '../modeli/stavka.dart';
import '../validatori.dart';

class EkranObrasca extends StatefulWidget {
  final Knjiga? knjiga; // null = nova knjiga, inače uređivanje

  const EkranObrasca({super.key, this.knjiga});

  @override
  State<EkranObrasca> createState() => _EkranObrascaState();
}

class _EkranObrascaState extends State<EkranObrasca> {
  final _kljuc = GlobalKey<FormState>();
  final _naslovKontroler = TextEditingController();
  final _autorKontroler = TextEditingController();
  final _stranicaKontroler = TextEditingController();
  String _zanr = zanrovi.first;
  bool _procitana = false;
  bool _omiljena = false;   

  @override
  void initState() {
    super.initState();
    final k = widget.knjiga;
    if (k != null) {
      _procitana = k.procitana;
      _omiljena = k.omiljena;
      _naslovKontroler.text = k.naslov;
      _autorKontroler.text = k.autor;
      _stranicaKontroler.text = k.brojStranica.toString();
      _zanr = k.zanr;
    }
  }

  @override
  void dispose() {
    _naslovKontroler.dispose();
    _autorKontroler.dispose();
    _stranicaKontroler.dispose();
    super.dispose();
  }

  void _spremi() {
    if (!_kljuc.currentState!.validate()) return;

    final knjiga = Knjiga(
      id: widget.knjiga?.id ?? DateTime.now().microsecondsSinceEpoch.toString(),
      naslov: _naslovKontroler.text.trim(),
      autor: _autorKontroler.text.trim(),
      brojStranica: int.parse(_stranicaKontroler.text.trim()),
      zanr: _zanr,
      procitana: _procitana,
      omiljena: _omiljena,
    );
    Navigator.pop(context, knjiga);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(widget.knjiga == null ? 'Nova knjiga' : 'Uredi knjigu'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _kljuc,
          child: Column(
            children: [
              TextFormField(
                controller: _naslovKontroler,
                decoration: const InputDecoration(
                  labelText: 'Naslov',
                  border: OutlineInputBorder(),
                ),
                validator: validirajNaslov,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _autorKontroler,
                decoration: const InputDecoration(
                  labelText: 'Autor',
                  border: OutlineInputBorder(),
                ),
                validator: validirajAutora,
              ),
              const SizedBox(height: 16),
              TextFormField(
                controller: _stranicaKontroler,
                keyboardType: TextInputType.number,
                decoration: const InputDecoration(
                  labelText: 'Broj stranica (1 – 5000)',
                  border: OutlineInputBorder(),
                ),
                validator: validirajStranice,
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: _zanr,
                decoration: const InputDecoration(
                  labelText: 'Žanr',
                  border: OutlineInputBorder(),
                ),
                items: zanrovi
                    .map((z) => DropdownMenuItem(value: z, child: Text(z)))
                    .toList(),
                onChanged: (nova) {
                  setState(() {
                    _zanr = nova!;
                  });
                },
              ),
              SwitchListTile(
                title: const Text('Već pročitana'),
                value: _procitana,
                onChanged: (v) {
                  setState(() {
                    _procitana = v;
                  });
                },
              ),
              SwitchListTile(
                title: const Text('Omiljena'),
                value: _omiljena,
                onChanged: (v) {
                  setState(() {
                    _omiljena = v;
                  });
                },
              ),
              const SizedBox(height: 16),
              ElevatedButton(
                onPressed: _spremi,
                child: const Text('Spremi'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
