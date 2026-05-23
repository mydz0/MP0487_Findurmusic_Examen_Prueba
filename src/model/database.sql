CREATE DATABASE IF NOT EXISTS mp0487_findurmusic;
USE mp0487_findurmusic;

CREATE TABLE USUARIO (
    ID INT AUTO_INCREMENT PRIMARY KEY,
    Correo_electronico VARCHAR(150) NOT NULL UNIQUE,
    Contrasena VARCHAR(255) NOT NULL,
    esAdmin TINYINT(1) NOT NULL DEFAULT 0
);
CREATE TABLE EVENTO (
    ID INT AUTO_INCREMENT PRIMARY KEY,
    Nombre VARCHAR(100) NOT NULL UNIQUE,
    Localizacion VARCHAR(150) NOT NULL,
    Tipo VARCHAR(50) NOT NULL,
    ID_Usuario INT,
    FOREIGN KEY (ID_Usuario) REFERENCES USUARIO(ID) ON DELETE SET NULL
);

-- Contraseña de todos los usuarios de prueba: password123
INSERT INTO USUARIO (Correo_electronico, Contrasena, esAdmin) VALUES
('admin@findurmusic.com',  '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 1),
('maria.garcia@gmail.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 0),
('juan.lopez@gmail.com',   '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 0),
('ana.martinez@gmail.com', '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 0),
('carlos.ruiz@gmail.com',  '$2y$10$92IXUNpkjO0rOQ5byMi.Ye4oKoEa3Ro9llC/.og/at2.uheWG/igi', 0);

-- ID_Usuario = 1 corresponde a admin@findurmusic.com
INSERT INTO EVENTO (Nombre, Localizacion, Tipo, ID_Usuario) VALUES
('Tech Summit 2025',        'Madrid',    'Conferencia', 1),
('Sound Solidario',         'Valencia',  'Deportivo',   1),
('Concierto Primavera',     'Barcelona', 'Musical',     1),
('Expo Comic',              'Sevilla',   'Exposicion',  1),
('Feria del Libro',         'Granada',   'Cultural',    1),
('Festival Jazz Nocturno',  'Bilbao',    'Musical',     1),
('Cumbre Startup Spain',    'Madrid',    'Conferencia', 1),
('Maraton Ciudad Condal',   'Barcelona', 'Deportivo',   1),
('Muestra de Arte Urbano',  'Valencia',  'Exposicion',  1),
('Festival de Flamenco',    'Sevilla',   'Musical',     1),
('Foro de Innovacion Digital', 'Malaga', 'Conferencia', 1),
('Mercado Medieval',        'Toledo',    'Cultural',    1),
('Concierto Sinfonica',     'Zaragoza',  'Musical',     1),
('Campeonato de Padel',     'Murcia',    'Deportivo',   1);