# 🎬 Kino Projekt – Databázový návrh

## 📖 Popis
Snažil jsem se navrhnout databázi pro kino, která by pokrývala základní provoz.  
Mám v ní tabulky pro filmy, kde ukládám název, délku a žánr.  
Dále jsem vytvořil tabulku projekcí, která určuje, kdy a v jakém sále se film promítá.  
K tomu jsem přidal tabulku rezervací a vstupenek, aby se dalo evidovat, kdo si koupil lístek, na jakou projekci a kolik jich má.  
Nechybí ani tabulka zákazníků s jejich údaji.  
Celé jsem to navrhl tak, aby mezi tabulkami byly logické vazby přes cizí klíče – například rezervace odkazuje na projekci i na zákazníka.  
Cílem bylo, aby databáze byla prakticky použitelná pro správu kina a případně i pro prodej zboží, jako je občerstvení.

---

## 🖼️ ER Diagram
![ER Diagram](./Náhled_dbdiagram.png)



---

## 💻 Databázový kód v dbdiagram
```dbml
Enum "nakup_stav_enum" {
  "novy"
  "uhrazeno"
  "odeslano"
  "stornovano"
}

Table "film" {
  "id_filmu" int(11) [pk, not null]
  "nazev" varchar(100) [not null]
  "delka_min" int(11) [not null]
  "reziser" varchar(100) [not null]
  "doporuceny_vek" int(11) [not null, default: 0]
}

Table "film_zanr" {
  "id_filmu" int(11) [not null]
  "id_zanru" int(11) [not null]

  Indexes {
    (id_filmu, id_zanru) [pk]
  }
}

Table "nakup" {
  "id_nakupu" int(11) [pk, not null]
  "id_uzivatele" int(11) [not null]
  "id_produktu" int(11) [not null]
  "mnozstvi" int(11) [not null, default: 1]
  "cena_za_kus" decimal(8,2) [not null]
  "cena_celkem" decimal(10,2)
  "stav" nakup_stav_enum [not null, default: 'novy']
  "datum_nakupu" datetime [not null, default: `current_timestamp()`]
}

Table "obchod" {
  "id_produktu" int(11) [pk, not null]
  "id_typ" int(11) [not null]
  "nazev" varchar(100) [not null]
  "cena" decimal(8,2) [not null]
  "dostupnost" tinyint(1) [not null, default: 1]
  "id_filmu" int(11) [default: NULL]
}

Table "projekce" {
  "id_projekce" int(11) [pk, not null]
  "id_filmu" int(11) [not null]
  "id_salu" int(11) [not null]
  "zacatek" datetime [not null]
  "cena" decimal(8,2) [not null]
}

Table "rezervace" {
  "id_rezervace" int(11) [pk, not null]
  "id_uzivatele" int(11) [not null]
  "id_projekce" int(11) [not null]
  "id_sedadla" int(11) [not null]
  "datum_rezervace" datetime [not null, default: `current_timestamp()`]
}

Table "sal" {
  "id_salu" int(11) [pk, not null]
  "cislo_salu" int(11) [not null]
  "kapacita" int(11) [not null]
}

Table "sedadlo" {
  "id_sedadla" int(11) [pk, not null]
  "id_salu" int(11) [not null]
  "rada" varchar(5) [not null]
  "cislo_sedadla" int(11) [not null]
}

Table "typ" {
  "id_typ" int(11) [pk, not null]
  "typ_nazev" varchar(100) [not null]
}

Table "uzivatel" {
  "id_uzivatele" int(11) [pk, not null]
  "jmeno" varchar(50) [not null]
  "prijmeni" varchar(50) [not null]
  "email" varchar(100) [not null]
  "telefon" varchar(20) [default: NULL]
  "profilovka_url" varchar(255) [default: NULL]
}

Table "zanr" {
  "id_zanru" int(11) [pk, not null]
  "nazev" varchar(50) [not null]
}

Ref "fk_filmzanr_film":"film"."id_filmu" < "film_zanr"."id_filmu" [update: cascade, delete: cascade]

Ref "fk_filmzanr_zanr":"zanr"."id_zanru" < "film_zanr"."id_zanru" [update: cascade, delete: cascade]

Ref "fk_nakup_produkt":"obchod"."id_produktu" < "nakup"."id_produktu" [update: cascade]

Ref "fk_nakup_uzivatel":"uzivatel"."id_uzivatele" < "nakup"."id_uzivatele" [update: cascade]

Ref "fk_obchod_film":"film"."id_filmu" < "obchod"."id_filmu" [update: cascade, delete: set null]

Ref "fk_obchod_typ":"typ"."id_typ" < "obchod"."id_typ" [update: cascade]

Ref "fk_projekce_film":"film"."id_filmu" < "projekce"."id_filmu" [update: cascade]

Ref "fk_projekce_sal":"sal"."id_salu" < "projekce"."id_salu" [update: cascade]

Ref "fk_rez_projekce":"projekce"."id_projekce" < "rezervace"."id_projekce" [update: cascade, delete: cascade]

Ref "fk_rez_sedadlo":"sedadlo"."id_sedadla" < "rezervace"."id_sedadla" [update: cascade]

Ref "fk_rez_uzivatel":"uzivatel"."id_uzivatele" < "rezervace"."id_uzivatele" [update: cascade]

Ref "fk_sedadlo_sal":"sal"."id_salu" < "sedadlo"."id_salu" [update: cascade, delete: cascade]
