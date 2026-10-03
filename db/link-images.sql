-- Ajuste as chaves caso os arquivos estejam dentro de uma pasta no bucket.
UPDATE wines SET image_key = 'wine_1.png' WHERE name = 'Château Luminaire';
UPDATE wines SET image_key = 'wine_2.png' WHERE name = 'Domaine de l''Aube';
UPDATE wines SET image_key = 'wine_3.png' WHERE name = 'Reserva Nostalgia';
