-- phpMyAdmin SQL Dump
-- version 5.2.1
-- https://www.phpmyadmin.net/
--
-- Počítač: 127.0.0.1
-- Vytvořeno: Sob 13. pro 2025, 22:16
-- Verze serveru: 10.4.32-MariaDB
-- Verze PHP: 8.2.12

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Databáze: `kino_projekt`
--

-- --------------------------------------------------------

--
-- Struktura tabulky `film`
--

CREATE TABLE `film` (
  `id_filmu` int(11) NOT NULL,
  `nazev` varchar(100) NOT NULL,
  `delka_min` int(11) NOT NULL,
  `reziser` varchar(100) NOT NULL,
  `doporuceny_vek` int(11) NOT NULL DEFAULT 0
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Vypisuji data pro tabulku `film`
--

INSERT INTO `film` (`id_filmu`, `nazev`, `delka_min`, `reziser`, `doporuceny_vek`) VALUES
(1, 'Matrix', 136, 'Lana Wachowski', 15),
(2, 'Forrest Gump', 142, 'Robert Zemeckis', 12),
(3, 'Avengers: Endgame', 181, 'Anthony Russo', 12),
(4, 'Pulp Fiction', 154, 'Quentin Tarantino', 18);

-- --------------------------------------------------------

--
-- Struktura tabulky `film_zanr`
--

CREATE TABLE `film_zanr` (
  `id_filmu` int(11) NOT NULL,
  `id_zanru` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Vypisuji data pro tabulku `film_zanr`
--

INSERT INTO `film_zanr` (`id_filmu`, `id_zanru`) VALUES
(1, 4),
(2, 3),
(3, 1),
(3, 4),
(4, 3);

-- --------------------------------------------------------

--
-- Struktura tabulky `nakup`
--

CREATE TABLE `nakup` (
  `id_nakupu` int(11) NOT NULL,
  `id_uzivatele` int(11) NOT NULL,
  `id_produktu` int(11) NOT NULL,
  `mnozstvi` int(11) NOT NULL DEFAULT 1,
  `cena_za_kus` decimal(8,2) NOT NULL,
  `cena_celkem` decimal(10,2) GENERATED ALWAYS AS (`mnozstvi` * `cena_za_kus`) STORED,
  `stav` enum('novy','uhrazeno','odeslano','stornovano') NOT NULL DEFAULT 'novy',
  `datum_nakupu` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Vypisuji data pro tabulku `nakup`
--

INSERT INTO `nakup` (`id_nakupu`, `id_uzivatele`, `id_produktu`, `mnozstvi`, `cena_za_kus`, `stav`, `datum_nakupu`) VALUES
(1, 1, 1, 1, 299.00, 'uhrazeno', '2025-11-27 21:18:22'),
(2, 2, 2, 1, 399.00, 'novy', '2025-11-27 21:18:22'),
(3, 3, 3, 2, 499.00, 'odeslano', '2025-11-27 21:18:22');

-- --------------------------------------------------------

--
-- Struktura tabulky `obchod`
--

CREATE TABLE `obchod` (
  `id_produktu` int(11) NOT NULL,
  `id_typ` int(11) NOT NULL,
  `nazev` varchar(100) NOT NULL,
  `cena` decimal(8,2) NOT NULL,
  `dostupnost` tinyint(1) NOT NULL DEFAULT 1,
  `id_filmu` int(11) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Vypisuji data pro tabulku `obchod`
--

INSERT INTO `obchod` (`id_produktu`, `id_typ`, `nazev`, `cena`, `dostupnost`, `id_filmu`) VALUES
(1, 1, 'Matrix DVD', 299.00, 1, 1),
(2, 2, 'Avengers Blu-ray', 399.00, 1, 3),
(3, 3, 'Pulp Fiction tričko', 499.00, 1, 4),
(4, 4, 'Digitální vstupenka Forrest Gump', 120.00, 1, 2);

-- --------------------------------------------------------

--
-- Struktura tabulky `projekce`
--

CREATE TABLE `projekce` (
  `id_projekce` int(11) NOT NULL,
  `id_filmu` int(11) NOT NULL,
  `id_salu` int(11) NOT NULL,
  `zacatek` datetime NOT NULL,
  `cena` decimal(8,2) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Vypisuji data pro tabulku `projekce`
--

INSERT INTO `projekce` (`id_projekce`, `id_filmu`, `id_salu`, `zacatek`, `cena`) VALUES
(1, 1, 1, '2025-11-27 18:00:00', 150.00),
(2, 2, 2, '2025-11-27 20:00:00', 120.00),
(3, 3, 1, '2025-11-28 19:00:00', 180.00);

-- --------------------------------------------------------

--
-- Struktura tabulky `rezervace`
--

CREATE TABLE `rezervace` (
  `id_rezervace` int(11) NOT NULL,
  `id_uzivatele` int(11) NOT NULL,
  `id_projekce` int(11) NOT NULL,
  `id_sedadla` int(11) NOT NULL,
  `datum_rezervace` datetime NOT NULL DEFAULT current_timestamp()
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Vypisuji data pro tabulku `rezervace`
--

INSERT INTO `rezervace` (`id_rezervace`, `id_uzivatele`, `id_projekce`, `id_sedadla`, `datum_rezervace`) VALUES
(1, 1, 1, 1, '2025-11-27 21:18:22'),
(2, 2, 1, 4, '2025-11-27 21:18:22'),
(3, 3, 2, 5, '2025-11-27 21:18:22');

-- --------------------------------------------------------

--
-- Struktura tabulky `sal`
--

CREATE TABLE `sal` (
  `id_salu` int(11) NOT NULL,
  `cislo_salu` int(11) NOT NULL,
  `kapacita` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Vypisuji data pro tabulku `sal`
--

INSERT INTO `sal` (`id_salu`, `cislo_salu`, `kapacita`) VALUES
(1, 1, 100),
(2, 2, 80);

-- --------------------------------------------------------

--
-- Struktura tabulky `sedadlo`
--

CREATE TABLE `sedadlo` (
  `id_sedadla` int(11) NOT NULL,
  `id_salu` int(11) NOT NULL,
  `rada` varchar(5) NOT NULL,
  `cislo_sedadla` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Vypisuji data pro tabulku `sedadlo`
--

INSERT INTO `sedadlo` (`id_sedadla`, `id_salu`, `rada`, `cislo_sedadla`) VALUES
(1, 1, 'A', 1),
(2, 1, 'A', 2),
(3, 1, 'B', 1),
(4, 1, 'B', 2),
(5, 2, 'A', 1),
(6, 2, 'A', 2);

-- --------------------------------------------------------

--
-- Struktura tabulky `typ`
--

CREATE TABLE `typ` (
  `id_typ` int(11) NOT NULL,
  `typ_nazev` varchar(100) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Vypisuji data pro tabulku `typ`
--

INSERT INTO `typ` (`id_typ`, `typ_nazev`) VALUES
(2, 'Blu-ray'),
(4, 'Digitální vstupenka'),
(1, 'DVD'),
(3, 'Merchandise');

-- --------------------------------------------------------

--
-- Struktura tabulky `uzivatel`
--

CREATE TABLE `uzivatel` (
  `id_uzivatele` int(11) NOT NULL,
  `jmeno` varchar(50) NOT NULL,
  `prijmeni` varchar(50) NOT NULL,
  `email` varchar(100) NOT NULL,
  `telefon` varchar(20) DEFAULT NULL,
  `profilovka_url` varchar(255) DEFAULT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Vypisuji data pro tabulku `uzivatel`
--

INSERT INTO `uzivatel` (`id_uzivatele`, `jmeno`, `prijmeni`, `email`, `telefon`, `profilovka_url`) VALUES
(1, 'Jan', 'Novák', 'jan.novak@example.com', '+420777111222', NULL),
(2, 'Petra', 'Svobodová', 'petra.svobodova@example.com', '+420777333444', NULL),
(3, 'Martin', 'Kovář', 'martin.kovar@example.com', '+420777555666', NULL);

-- --------------------------------------------------------

--
-- Struktura tabulky `zanr`
--

CREATE TABLE `zanr` (
  `id_zanru` int(11) NOT NULL,
  `nazev` varchar(50) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_general_ci;

--
-- Vypisuji data pro tabulku `zanr`
--

INSERT INTO `zanr` (`id_zanru`, `nazev`) VALUES
(1, 'Akční'),
(3, 'Drama'),
(2, 'Komedie'),
(4, 'Sci-Fi');

--
-- Indexy pro exportované tabulky
--

--
-- Indexy pro tabulku `film`
--
ALTER TABLE `film`
  ADD PRIMARY KEY (`id_filmu`),
  ADD INDEX idx_film_nazev (nazev);

--
-- Indexy pro tabulku `film_zanr`
--
ALTER TABLE `film_zanr`
  ADD PRIMARY KEY (`id_filmu`,`id_zanru`),
  ADD KEY `fk_filmzanr_zanr` (`id_zanru`);

--
-- Indexy pro tabulku `nakup`
--
ALTER TABLE `nakup`
  ADD PRIMARY KEY (`id_nakupu`),
  ADD KEY `idx_nakup_uzivatel` (`id_uzivatele`),
  ADD KEY `idx_nakup_produkt` (`id_produktu`);

--
-- Indexy pro tabulku `obchod`
--
ALTER TABLE `obchod`
  ADD PRIMARY KEY (`id_produktu`),
  ADD KEY `idx_obchod_typ` (`id_typ`),
  ADD KEY `idx_obchod_film` (`id_filmu`),
  ADD INDEX idx_obchod_nazev (nazev);

--
-- Indexy pro tabulku `projekce`
--
ALTER TABLE `projekce`
  ADD PRIMARY KEY (`id_projekce`),
  ADD UNIQUE KEY `uk_projekce_unik` (`id_salu`,`zacatek`),
  ADD KEY `idx_projekce_film` (`id_filmu`),
  ADD KEY `idx_projekce_sal` (`id_salu`);

--
-- Indexy pro tabulku `rezervace`
--
ALTER TABLE `rezervace`
  ADD PRIMARY KEY (`id_rezervace`),
  ADD UNIQUE KEY `uk_rezervace_jedno_sedadlo` (`id_projekce`,`id_sedadla`),
  ADD KEY `idx_rez_uzivatel` (`id_uzivatele`),
  ADD KEY `idx_rez_sedadlo` (`id_sedadla`);

--
-- Indexy pro tabulku `sal`
--
ALTER TABLE `sal`
  ADD PRIMARY KEY (`id_salu`),
  ADD UNIQUE KEY `uk_sal_cislo` (`cislo_salu`);

--
-- Indexy pro tabulku `sedadlo`
--
ALTER TABLE `sedadlo`
  ADD PRIMARY KEY (`id_sedadla`),
  ADD UNIQUE KEY `uk_sedadlo_v_salu` (`id_salu`,`rada`,`cislo_sedadla`),
  ADD KEY `idx_sedadlo_sal` (`id_salu`);

--
-- Indexy pro tabulku `typ`
--
ALTER TABLE `typ`
  ADD PRIMARY KEY (`id_typ`),
  ADD UNIQUE KEY `uk_typ_nazev` (`typ_nazev`),
  ADD INDEX idx_typ_nazev (typ_nazev);

--
-- Indexy pro tabulku `uzivatel`
--
ALTER TABLE `uzivatel`
  ADD PRIMARY KEY (`id_uzivatele`),
  ADD UNIQUE KEY `uk_uzivatel_email` (`email`),
  ADD INDEX idx_uzivatel_prijmeni (prijmeni),
  ADD INDEX idx_uzivatel_email (email);


--
-- Indexy pro tabulku `zanr`
--
ALTER TABLE `zanr`
  ADD PRIMARY KEY (`id_zanru`),
  ADD UNIQUE KEY `uk_zanr_nazev` (`nazev`),
  ADD INDEX idx_zanr_nazev (nazev);

--
-- AUTO_INCREMENT pro tabulky
--

--
-- AUTO_INCREMENT pro tabulku `film`
--
ALTER TABLE `film`
  
  MODIFY `id_filmu` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;
  
--
-- AUTO_INCREMENT pro tabulku `nakup`
--
ALTER TABLE `nakup`
  MODIFY `id_nakupu` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT pro tabulku `obchod`
--
ALTER TABLE `obchod`
  MODIFY `id_produktu` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;
  

--
-- AUTO_INCREMENT pro tabulku `projekce`
--
ALTER TABLE `projekce`
  MODIFY `id_projekce` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT pro tabulku `rezervace`
--
ALTER TABLE `rezervace`
  MODIFY `id_rezervace` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT pro tabulku `sal`
--
ALTER TABLE `sal`
  MODIFY `id_salu` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT pro tabulku `sedadlo`
--
ALTER TABLE `sedadlo`
  MODIFY `id_sedadla` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

--
-- AUTO_INCREMENT pro tabulku `typ`
--
ALTER TABLE `typ`
  MODIFY `id_typ` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;
  

--
-- AUTO_INCREMENT pro tabulku `uzivatel`
--
ALTER TABLE `uzivatel`
  MODIFY `id_uzivatele` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;
  
--
-- AUTO_INCREMENT pro tabulku `zanr`
--
ALTER TABLE `zanr`
  MODIFY `id_zanru` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;
  

--
-- Omezení pro exportované tabulky
--

--
-- Omezení pro tabulku `film_zanr`
--
ALTER TABLE `film_zanr`
  ADD CONSTRAINT `fk_filmzanr_film` FOREIGN KEY (`id_filmu`) REFERENCES `film` (`id_filmu`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_filmzanr_zanr` FOREIGN KEY (`id_zanru`) REFERENCES `zanr` (`id_zanru`) ON DELETE CASCADE ON UPDATE CASCADE;

--
-- Omezení pro tabulku `nakup`
--
ALTER TABLE `nakup`
  ADD CONSTRAINT `fk_nakup_produkt` FOREIGN KEY (`id_produktu`) REFERENCES `obchod` (`id_produktu`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_nakup_uzivatel` FOREIGN KEY (`id_uzivatele`) REFERENCES `uzivatel` (`id_uzivatele`) ON UPDATE CASCADE;

--
-- Omezení pro tabulku `obchod`
--
ALTER TABLE `obchod`
  ADD CONSTRAINT `fk_obchod_film` FOREIGN KEY (`id_filmu`) REFERENCES `film` (`id_filmu`) ON DELETE SET NULL ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_obchod_typ` FOREIGN KEY (`id_typ`) REFERENCES `typ` (`id_typ`) ON UPDATE CASCADE;

--
-- Omezení pro tabulku `projekce`
--
ALTER TABLE `projekce`
  ADD CONSTRAINT `fk_projekce_film` FOREIGN KEY (`id_filmu`) REFERENCES `film` (`id_filmu`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_projekce_sal` FOREIGN KEY (`id_salu`) REFERENCES `sal` (`id_salu`) ON UPDATE CASCADE;
  

--
-- Omezení pro tabulku `rezervace`
--
ALTER TABLE `rezervace`
  ADD CONSTRAINT `fk_rez_projekce` FOREIGN KEY (`id_projekce`) REFERENCES `projekce` (`id_projekce`) ON DELETE CASCADE ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_rez_sedadlo` FOREIGN KEY (`id_sedadla`) REFERENCES `sedadlo` (`id_sedadla`) ON UPDATE CASCADE,
  ADD CONSTRAINT `fk_rez_uzivatel` FOREIGN KEY (`id_uzivatele`) REFERENCES `uzivatel` (`id_uzivatele`) ON UPDATE CASCADE;

--
-- Omezení pro tabulku `sedadlo`
--
ALTER TABLE `sedadlo`
  ADD CONSTRAINT `fk_sedadlo_sal` FOREIGN KEY (`id_salu`) REFERENCES `sal` (`id_salu`) ON DELETE CASCADE ON UPDATE CASCADE;
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
