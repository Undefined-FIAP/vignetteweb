-- Execute também em bancos existentes: CREATE TABLE IF NOT EXISTS não adiciona colunas.
BEGIN;
ALTER TABLE wines ADD COLUMN IF NOT EXISTS image_url VARCHAR(1000);

UPDATE wines SET image_url = 'https://vignette-imagens-268790346754-sa-east-1-an.s3.sa-east-1.amazonaws.com/images/wine_1.png' WHERE name = 'Château Luminaire';
UPDATE wines SET image_url = 'https://vignette-imagens-268790346754-sa-east-1-an.s3.sa-east-1.amazonaws.com/images/wine_2.png' WHERE name = 'Domaine de l''Aube';
UPDATE wines SET image_url = 'https://vignette-imagens-268790346754-sa-east-1-an.s3.sa-east-1.amazonaws.com/images/wine_3.png' WHERE name = 'Reserva Nostalgia';
COMMIT;
