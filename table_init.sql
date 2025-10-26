CREATE SCHEMA IF NOT EXISTS salam;

SET search_path TO salam;

CREATE TABLE mahasiswas (
    id SERIAL PRIMARY KEY,
    nim VARCHAR(15) UNIQUE NOT NULL,
    nama VARCHAR(100) NOT NULL,
    umur INT CHECK (umur > 16),
    angkatan INT CHECK (angkatan >= 2010 AND angkatan <= EXTRACT(YEAR FROM CURRENT_DATE))
);

INSERT INTO salam.mahasiswas (nim, nama, umur, angkatan) VALUES
('1237050010', 'Fathurrohman', 20, 2022),
('1237050011', 'Al', 21, 2021),
('1237050012', 'Hanif', 22, 2020);
