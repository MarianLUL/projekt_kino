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
![ER Diagram](./diagram.png)

*(nahraj si svůj obrázek ER diagramu do repozitáře jako `diagram.png` a bude se zobrazovat)*

---

## 💻 Databázový kód
```sql
-- Sem vlož svůj SQL nebo DBML kód
-- Například CREATE TABLE příkazy nebo DBML model
