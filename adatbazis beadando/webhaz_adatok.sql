

INSERT INTO kategoria (megnevezes) VALUES ('Elektronika');
INSERT INTO kategoria (megnevezes) VALUES ('Konyvek');

INSERT INTO felhasznalo (nev, email, szallitasi_cim, regisztracio_datum)
VALUES ('Kiss Anna', 'anna.kiss@example.hu', '4024 Debrecen, Kossuth u. 12.', DATE '2026-10-05');

INSERT INTO felhasznalo (nev, email, szallitasi_cim, regisztracio_datum)
VALUES ('Nagy Peter', 'peter.nagy@example.hu', '3515 Miskolc, Egyetemvaros 1.', DATE '2026-11-02');

INSERT INTO termek (nev, leiras, egysegar, keszlet_db, kategoria_id)
VALUES ('Vezetek nelkuli eger', 'USB-s optikai eger', 5990, 25, 1);

INSERT INTO termek (nev, leiras, egysegar, keszlet_db, kategoria_id)
VALUES ('Adatbazisok jegyzet', 'Gyakorlati segedlet', 4500, 30, 2);

INSERT INTO rendeles (rendeles_datum, statusz, felhasznalo_id)
VALUES (DATE '2026-11-15', 'kiszallitva', 1);

INSERT INTO rendeles_tetel (rendeles_id, termek_id, mennyiseg, egysegar_rogzitett)
VALUES (1, 1, 2, 5990);

INSERT INTO rendeles_tetel (rendeles_id, termek_id, mennyiseg, egysegar_rogzitett)
VALUES (1, 2, 1, 4500);

COMMIT;
