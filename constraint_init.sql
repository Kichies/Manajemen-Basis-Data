SET search_path TO salam;

-- Test Primary Key
INSERT INTO mahasiswas (id, nim, nama, umur, angkatan)
VALUES (1, '1237050020', 'Alice', 20, 2022);

-- Test Unique NIM
INSERT INTO mahasiswas (nim, nama, umur, angkatan)
VALUES ('1237050010', 'Bob', 21, 2021);

-- Test Check Constraint - umur
INSERT INTO mahasiswas (nim, nama, umur, angkatan)
VALUES ('1237050021', 'Charlie', 15, 2023);

-- Test Check Constraint - angkatan
INSERT INTO mahasiswas (nim, nama, umur, angkatan)
VALUES ('1237050022', 'Diana', 22, 2005);

-- Test Valid Insert
INSERT INTO mahasiswas (nim, nama, umur, angkatan)
VALUES ('1237050023', 'Evan', 22, 2021);
