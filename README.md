# Moje knjige

Flutter aplikacija za vođenje popisa knjiga za čitanje. Korisnik dodaje
knjige (naslov, autor, broj stranica, žanr, status pročitanosti), uređuje
ih i briše. U naslovnoj traci prikazuje se brojač „Pročitano: X / Y".

## Podržane geste
- Dodir na knjigu (ili kvačica): označi / odznači kao pročitanu
- Dugi dodir na knjigu: uređivanje knjige
- Povlačenje ulijevo ili udesno: brisanje, uz SnackBar s radnjom „Poništi"
- Plutajući gumb „+": nova knjiga

## Pokretanje
```
flutter pub get
flutter run
```

## Snimke zaslona
![Popis](screenshots/popis.png)
![Obrazac s pogreškama](screenshots/obrazac.png)
![SnackBar nakon brisanja](screenshots/snackbar.png)
