-- ============================================================================
-- Datos de prueba iniciales para la tabla "equipos"
-- ============================================================================
-- Pega aquí abajo tu query INSERT INTO equipos (...) VALUES (...);
--
-- Notas:
--  * Este archivo se ejecuta automáticamente al arrancar el contenedor SOLO
--    cuando la tabla "equipos" está vacía (0 registros).
--  * Si cambias este archivo y ya tenías datos guardados en el volumen pgdata,
--    reinicia con volumen limpio usando:
--        docker compose down -v && docker compose up
--
-- Columnas de la tabla equipos:
--   id (UUID), numero_inventario, tipo_equipo ('desktop'|'laptop'|'monitor'|
--   'impresora'|'servidor'|'otro'), marca, modelo, numero_serie, procesador,
--   ram_gb, almacenamiento, sistema_operativo, estado ('activo'|'en_reparacion'|
--   'baja'|'almacen'), laboratorio, ubicacion, responsable, fecha_adquisicion,
--   fecha_ultima_revision, observaciones, created_at, updated_at
-- ============================================================================

-- Pega tu INSERT INTO equipos aquí:
INSERT INTO equipos (
  id, numero_inventario, tipo_equipo, marca, modelo, numero_serie,
  procesador, ram_gb, almacenamiento, sistema_operativo, estado,
  laboratorio, ubicacion, responsable, fecha_adquisicion,
  fecha_ultima_revision, observaciones, created_at, updated_at
) VALUES
(gen_random_uuid(), 'INV-2024-001', 'desktop', 'Dell', 'OptiPlex 7090', 'SN-000001', 'Intel Core i5-11500', 16, '512 GB SSD', 'Windows 11 Pro', 'activo', 'Laboratorio de Cómputo A', 'Edificio A - Aula 101', 'Ing. Carlos Ramírez', '2022-03-15', '2026-09-10', 'Equipo en buen estado', NOW(), NOW()),
(gen_random_uuid(), 'INV-2024-002', 'desktop', 'Dell', 'OptiPlex 7090', 'SN-000002', 'Intel Core i5-11500', 16, '512 GB SSD', 'Windows 11 Pro', 'activo', 'Laboratorio de Cómputo A', 'Edificio A - Aula 101', 'Ing. Carlos Ramírez', '2022-03-15', '2026-09-10', NULL, NOW(), NOW()),
(gen_random_uuid(), 'INV-2024-003', 'desktop', 'HP', 'ProDesk 400 G7', 'SN-000003', 'Intel Core i5-10500', 8, '256 GB SSD', 'Windows 10 Pro', 'activo', 'Laboratorio de Cómputo A', 'Edificio A - Aula 101', 'Ing. Carlos Ramírez', '2021-08-20', '2026-08-05', 'Pendiente actualizar a Windows 11', NOW(), NOW()),
(gen_random_uuid(), 'INV-2024-004', 'desktop', 'HP', 'ProDesk 400 G7', 'SN-000004', 'Intel Core i5-10500', 8, '256 GB SSD', 'Windows 10 Pro', 'en_reparacion', 'Laboratorio de Cómputo A', 'Edificio A - Aula 101', 'Ing. Carlos Ramírez', '2021-08-20', '2026-10-22', 'Falla en fuente de poder', NOW(), NOW()),
(gen_random_uuid(), 'INV-2024-005', 'desktop', 'Lenovo', 'ThinkCentre M70s', 'SN-000005', 'Intel Core i7-10700', 16, '1 TB HDD + 256 GB SSD', 'Ubuntu 22.04 LTS', 'activo', 'Laboratorio de Software', 'Edificio B - Aula 201', 'M.C. Laura Hernández', '2022-01-10', '2026-07-18', NULL, NOW(), NOW()),
(gen_random_uuid(), 'INV-2024-006', 'desktop', 'Lenovo', 'ThinkCentre M70s', 'SN-000006', 'Intel Core i7-10700', 16, '1 TB HDD + 256 GB SSD', 'Ubuntu 22.04 LTS', 'activo', 'Laboratorio de Software', 'Edificio B - Aula 201', 'M.C. Laura Hernández', '2022-01-10', '2026-07-18', NULL, NOW(), NOW()),
(gen_random_uuid(), 'INV-2024-007', 'desktop', 'Lenovo', 'ThinkCentre M70s', 'SN-000007', 'Intel Core i7-10700', 16, '1 TB HDD + 256 GB SSD', 'Ubuntu 22.04 LTS', 'activo', 'Laboratorio de Software', 'Edificio B - Aula 201', 'M.C. Laura Hernández', '2022-01-10', '2026-07-18', NULL, NOW(), NOW()),
(gen_random_uuid(), 'INV-2024-008', 'desktop', 'Acer', 'Veriton X2690G', 'SN-000008', 'Intel Core i3-10100', 8, '500 GB HDD', 'Windows 10 Pro', 'baja', 'Laboratorio de Cómputo B', 'Edificio A - Aula 103', 'Ing. Carlos Ramírez', '2019-05-12', '2025-11-30', 'Fuera de servicio, en espera de dictamen', NOW(), NOW()),
(gen_random_uuid(), 'INV-2024-009', 'desktop', 'Acer', 'Veriton X2690G', 'SN-000009', 'Intel Core i3-10100', 8, '500 GB HDD', 'Windows 10 Pro', 'activo', 'Laboratorio de Cómputo B', 'Edificio A - Aula 103', 'Ing. Carlos Ramírez', '2019-05-12', '2026-06-14', NULL, NOW(), NOW()),
(gen_random_uuid(), 'INV-2024-010', 'desktop', 'Dell', 'Precision 3660', 'SN-000010', 'Intel Core i9-12900', 64, '1 TB NVMe SSD', 'Windows 11 Pro for Workstations', 'activo', 'Laboratorio de Multimedia', 'Edificio C - Aula 301', 'Lic. Andrea Torres', '2023-02-27', '2026-10-01', 'Estación de render y edición de video', NOW(), NOW()),
(gen_random_uuid(), 'INV-2024-011', 'desktop', 'Apple', 'iMac 24" M1', 'SN-000011', 'Apple M1', 16, '512 GB SSD', 'macOS Sonoma', 'activo', 'Laboratorio de Multimedia', 'Edificio C - Aula 301', 'Lic. Andrea Torres', '2023-04-18', '2026-10-01', NULL, NOW(), NOW()),
(gen_random_uuid(), 'INV-2024-012', 'desktop', 'Apple', 'iMac 24" M1', 'SN-000012', 'Apple M1', 16, '512 GB SSD', 'macOS Sonoma', 'activo', 'Laboratorio de Multimedia', 'Edificio C - Aula 301', 'Lic. Andrea Torres', '2023-04-18', '2026-10-01', NULL, NOW(), NOW()),
(gen_random_uuid(), 'INV-2024-013', 'laptop', 'Dell', 'Latitude 5420', 'SN-000013', 'Intel Core i5-1145G7', 16, '512 GB SSD', 'Windows 11 Pro', 'activo', 'Laboratorio de Redes', 'Edificio B - Aula 205', 'Ing. Miguel Salazar', '2022-09-05', '2026-08-12', NULL, NOW(), NOW()),
(gen_random_uuid(), 'INV-2024-014', 'laptop', 'Dell', 'Latitude 5420', 'SN-000014', 'Intel Core i5-1145G7', 16, '512 GB SSD', 'Windows 11 Pro', 'activo', 'Laboratorio de Redes', 'Edificio B - Aula 205', 'Ing. Miguel Salazar', '2022-09-05', '2026-08-12', NULL, NOW(), NOW()),
(gen_random_uuid(), 'INV-2024-015', 'laptop', 'HP', 'ProBook 450 G8', 'SN-000015', 'Intel Core i5-1135G7', 8, '256 GB SSD', 'Windows 10 Pro', 'en_reparacion', 'Laboratorio de Redes', 'Edificio B - Aula 205', 'Ing. Miguel Salazar', '2021-11-22', '2026-10-28', 'Reemplazo de batería en proceso', NOW(), NOW()),
(gen_random_uuid(), 'INV-2024-016', 'laptop', 'HP', 'EliteBook 840 G8', 'SN-000016', 'Intel Core i7-1165G7', 16, '512 GB SSD', 'Windows 11 Pro', 'activo', 'Laboratorio de Electrónica', 'Edificio D - Aula 102', 'Dr. Fernando Gutiérrez', '2022-06-30', '2026-09-20', NULL, NOW(), NOW()),
(gen_random_uuid(), 'INV-2024-017', 'laptop', 'Lenovo', 'ThinkPad T14 Gen 2', 'SN-000017', 'AMD Ryzen 5 PRO 5650U', 16, '512 GB SSD', 'Windows 11 Pro', 'activo', 'Laboratorio de Electrónica', 'Edificio D - Aula 102', 'Dr. Fernando Gutiérrez', '2022-10-14', '2026-09-20', NULL, NOW(), NOW()),
(gen_random_uuid(), 'INV-2024-018', 'laptop', 'Lenovo', 'IdeaPad 3 15ITL6', 'SN-000018', 'Intel Core i3-1115G4', 8, '256 GB SSD', 'Windows 11 Home', 'activo', 'Laboratorio de Cómputo B', 'Edificio A - Aula 103', 'Ing. Carlos Ramírez', '2023-01-09', '2026-05-27', 'Equipo de préstamo a alumnos', NOW(), NOW()),
(gen_random_uuid(), 'INV-2024-019', 'laptop', 'Asus', 'VivoBook 15 X515', 'SN-000019', 'Intel Core i5-1135G7', 8, '512 GB SSD', 'Windows 11 Home', 'activo', 'Laboratorio de Cómputo B', 'Edificio A - Aula 103', 'Ing. Carlos Ramírez', '2023-01-09', '2026-05-27', 'Equipo de préstamo a alumnos', NOW(), NOW()),
(gen_random_uuid(), 'INV-2024-020', 'laptop', 'Lenovo', 'ThinkPad E14', 'SN-000020', 'Intel Core i5-1235U', 16, '512 GB NVMe SSD', 'Windows 11 Pro', 'activo', 'Laboratorio de Software', 'Edificio B - Aula 202', 'M.C. Laura Hernández', '2024-02-12', '2026-10-15', 'Asignada para desarrollo y pruebas de software', NOW(), NOW()),
(gen_random_uuid(), 'INV-2024-021', 'laptop', 'MacBook', 'Air M2', 'SN-000021', 'Apple M2', 16, '512 GB SSD', 'macOS Sonoma', 'activo', 'Laboratorio de Multimedia', 'Edificio C - Aula 302', 'Lic. Andrea Torres', '2023-07-03', '2026-10-01', 'Desarrollo de apps iOS', NOW(), NOW()),
(gen_random_uuid(), 'INV-2024-022', 'laptop', 'Dell', 'Inspiron 15 3520', 'SN-000022', 'Intel Core i5-1235U', 8, '512 GB SSD', 'Windows 11 Home', 'baja', 'Laboratorio de Cómputo B', 'Almacén general', 'Ing. Carlos Ramírez', '2018-04-11', '2025-03-19', 'Pantalla dañada, baja autorizada', NOW(), NOW()),
(gen_random_uuid(), 'INV-2024-023', 'servidor', 'Dell', 'PowerEdge R450', 'SN-000023', 'Intel Xeon Silver 4310', 64, '4 x 1 TB SAS RAID 5', 'Ubuntu Server 22.04 LTS', 'activo', 'Laboratorio de Redes', 'Site de comunicaciones', 'Ing. Miguel Salazar', '2023-03-21', '2026-09-30', 'Servidor de virtualización', NOW(), NOW()),
(gen_random_uuid(), 'INV-2024-024', 'servidor', 'HPE', 'ProLiant DL360 Gen10', 'SN-000024', 'Intel Xeon Gold 5218', 128, '8 x 1.2 TB SAS RAID 10', 'VMware ESXi 7.0', 'activo', 'Laboratorio de Redes', 'Site de comunicaciones', 'Ing. Miguel Salazar', '2021-12-02', '2026-09-30', 'Hospeda máquinas virtuales de prácticas', NOW(), NOW()),
(gen_random_uuid(), 'INV-2024-025', 'servidor', 'Lenovo', 'ThinkSystem SR250', 'SN-000025', 'Intel Xeon E-2288G', 32, '2 x 2 TB HDD RAID 1', 'Debian 12', 'en_reparacion', 'Laboratorio de Software', 'Site de comunicaciones', 'M.C. Laura Hernández', '2020-10-16', '2026-11-05', 'Servidor de repositorios Git, revisión de discos', NOW(), NOW()),
(gen_random_uuid(), 'INV-2024-026', 'impresora', 'HP', 'LaserJet Pro M404dn', 'SN-000026', NULL, NULL, NULL, NULL, 'activo', 'Laboratorio de Cómputo A', 'Edificio A - Aula 101', 'Ing. Carlos Ramírez', '2022-03-15', '2026-06-08', 'Impresora láser monocromática en red', NOW(), NOW()),
(gen_random_uuid(), 'INV-2024-027', 'impresora', 'Epson', 'EcoTank L3250', 'SN-000027', NULL, NULL, NULL, NULL, 'activo', 'Laboratorio de Multimedia', 'Edificio C - Aula 301', 'Lic. Andrea Torres', '2023-05-25', '2026-06-08', 'Sistema de tinta continua', NOW(), NOW()),
(gen_random_uuid(), 'INV-2024-028', 'otro', 'Epson', 'PowerLite X49', 'SN-000028', NULL, NULL, NULL, NULL, 'activo', 'Laboratorio de Cómputo A', 'Edificio A - Aula 101', 'Ing. Carlos Ramírez', '2020-02-07', '2026-04-15', 'Lámpara con 1,800 horas de uso', NOW(), NOW()),
(gen_random_uuid(), 'INV-2024-029', 'otro', 'BenQ', 'MS550', 'SN-000029', NULL, NULL, NULL, NULL, 'baja', 'Laboratorio de Electrónica', 'Edificio D - Aula 102', 'Dr. Fernando Gutiérrez', '2019-09-13', '2025-12-02', 'Lámpara agotada, pendiente de reemplazo', NOW(), NOW()),
(gen_random_uuid(), 'INV-2024-030', 'otro', 'Cisco', 'Catalyst 2960-X 24 puertos', 'SN-000030', NULL, NULL, NULL, 'Cisco IOS 15.2', 'activo', 'Laboratorio de Redes', 'Rack 1 - Site de comunicaciones', 'Ing. Miguel Salazar', '2021-06-28', '2026-09-30', 'Switch administrable para prácticas de redes', NOW(), NOW());