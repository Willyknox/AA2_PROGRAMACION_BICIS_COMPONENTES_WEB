-- DB & GRANT no son necesarios, ya han sido provisionados por TrueNAS:
-- CREATE DATABASE IF NOT EXISTS bikeshop;
-- GRANT ALL PRIVILEGES ON bikeshop.* TO 'bikeshop'@'%';
-- USE no es válido de forma nativa en PostgreSQL (se usa \c en psql).
-- Asegúrate de ejecutar este script conectado directamente a la bbdd bikeshop.
-- =============================================
-- TABLA: users (login + roles)
-- =============================================
CREATE TABLE IF NOT EXISTS users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    role VARCHAR(20) NOT NULL DEFAULT 'user'
);

-- =============================================
-- TABLA: bikes (bicicletas)
-- =============================================
CREATE TABLE IF NOT EXISTS bikes (
    id SERIAL PRIMARY KEY,
    model VARCHAR(100) NOT NULL,
    brand VARCHAR(100) NOT NULL,
    tire_inches INT NOT NULL DEFAULT 26,
    price REAL NOT NULL DEFAULT 0,
    is_ebike BOOLEAN NOT NULL DEFAULT FALSE,
    launch_date DATE DEFAULT CURRENT_DATE,
    image VARCHAR(255) DEFAULT 'default.jpg',
    description VARCHAR(500)
);

-- =============================================
-- TABLA: components (componentes de bicicleta)
-- =============================================
CREATE TABLE IF NOT EXISTS components (
    id SERIAL PRIMARY KEY,
    reference VARCHAR(50) NOT NULL UNIQUE,
    name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    compatible_shimano BOOLEAN NOT NULL DEFAULT FALSE,
    weight_grams REAL NOT NULL DEFAULT 0,
    entry_date DATE DEFAULT CURRENT_DATE,
    price REAL NOT NULL DEFAULT 0
);

-- =============================================
-- TABLA: customers (clientes)
-- =============================================
CREATE TABLE IF NOT EXISTS customers (
    id SERIAL PRIMARY KEY,
    national_id VARCHAR(20) NOT NULL UNIQUE,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    loyalty_points INT NOT NULL DEFAULT 0,
    balance REAL NOT NULL DEFAULT 0,
    is_member BOOLEAN NOT NULL DEFAULT FALSE,
    registration_date DATE DEFAULT CURRENT_DATE
);

-- =============================================
-- TABLA: orders (pedidos — relación customers + bikes)
-- =============================================
CREATE TABLE IF NOT EXISTS orders (
    id SERIAL PRIMARY KEY,
    customer_id INT NOT NULL,
    bike_id INT NOT NULL,
    order_date DATE DEFAULT CURRENT_DATE,
    total_amount REAL NOT NULL DEFAULT 0,
    status VARCHAR(30) NOT NULL DEFAULT 'pendiente',
    is_paid BOOLEAN NOT NULL DEFAULT FALSE,
    FOREIGN KEY (customer_id) REFERENCES customers(id) ON DELETE CASCADE,
    FOREIGN KEY (bike_id) REFERENCES bikes(id) ON DELETE CASCADE
);

-- =============================================
-- DATOS INICIALES
-- =============================================

-- Usuarios (admin y user)
INSERT INTO users (username, password, email, role) VALUES
    ('admin', 'admin', 'admin@bikeshop.com', 'admin'),
    ('user', 'user', 'user@bikeshop.com', 'user');

-- Bicicletas
INSERT INTO bikes (model, brand, tire_inches, price, is_ebike, launch_date, image, description) VALUES
    ('Trail Pro 500', 'Trek', 29, 1299.99, FALSE, '2025-03-15', 'trail-pro-500.jpg', 'Bicicleta de montaña para trail avanzado'),
    ('E-City Comfort', 'Specialized', 28, 2499.50, TRUE, '2025-06-01', 'e-city-comfort.jpg', 'Bicicleta eléctrica urbana de paseo'),
    ('Road SL7', 'Giant', 27, 3500.00, FALSE, '2024-11-20', 'road-sl7.jpg', 'Bicicleta de carretera profesional de carbono'),
    ('BMX Freestyle 20', 'Mongoose', 20, 450.00, FALSE, '2025-01-10', 'bmx-freestyle-20.jpg', 'BMX para freestyle y skatepark'),
    ('E-MTB Carbon X', 'Orbea', 29, 5999.99, TRUE, '2025-09-01', 'e-mtb-carbon-x.jpg', 'Bicicleta eléctrica de montaña de alta gama'),
    ('Kids Explorer', 'Decathlon', 16, 199.90, FALSE, '2025-04-20', 'kids-explorer.jpg', 'Bicicleta infantil para iniciación'),
    ('Gravel Adventure', 'Canyon', 28, 1899.00, FALSE, '2025-02-14', 'gravel-adventure.jpg', 'Bicicleta gravel para rutas mixtas'),
    ('Urban Fixie', 'Cinelli', 28, 799.00, FALSE, '2024-08-30', 'urban-fixie.jpg', 'Bicicleta fixie urbana de diseño');

-- Componentes
INSERT INTO components (reference, name, category, compatible_shimano, weight_grams, entry_date, price) VALUES
    ('SH-M8100', 'Shimano Deore XT M8100', 'Cambio trasero', TRUE, 254.0, '2025-01-15', 89.99),
    ('SR-PIKE', 'RockShox Pike Ultimate', 'Horquilla', FALSE, 1836.0, '2025-02-20', 899.00),
    ('WH-R9200', 'Shimano Dura-Ace C50', 'Ruedas', TRUE, 1461.0, '2025-03-10', 2199.00),
    ('BR-MT520', 'Shimano MT520 4-Pistones', 'Frenos', TRUE, 436.0, '2025-01-25', 129.50),
    ('SD-REVERB', 'RockShox Reverb Stealth', 'Tija telescópica', FALSE, 557.0, '2025-04-05', 329.00),
    ('CN-M8100', 'Shimano CN-M8100 12v', 'Cadena', TRUE, 252.0, '2025-02-01', 34.99),
    ('TI-CONTI', 'Continental Trail King 29x2.4', 'Neumático', FALSE, 850.0, '2025-03-18', 49.90),
    ('SL-GX-AXS', 'SRAM GX Eagle AXS', 'Mando de cambio', FALSE, 132.0, '2025-05-12', 299.00);

-- Clientes
INSERT INTO customers (national_id, name, email, loyalty_points, balance, is_member, registration_date) VALUES
    ('12345678A', 'Carlos García López', 'carlos@gmail.com', 150, 250.00, TRUE, '2024-06-15'),
    ('87654321B', 'María Fernández Ruiz', 'maria@hotmail.com', 80, 120.50, TRUE, '2024-09-20'),
    ('11223344C', 'Pedro Sánchez Martín', 'pedro@yahoo.es', 30, 50.00, FALSE, '2025-01-10'),
    ('55667788D', 'Ana López Jiménez', 'ana@gmail.com', 200, 500.75, TRUE, '2024-03-05'),
    ('99887766E', 'Luis Rodríguez Paz', 'luis@outlook.com', 10, 0.00, FALSE, '2025-04-01');

-- Pedidos
INSERT INTO orders (customer_id, bike_id, order_date, total_amount, status, is_paid) VALUES
    (1, 1, '2025-04-01', 1299.99, 'entregado', TRUE),
    (2, 2, '2025-04-05', 2499.50, 'enviado', TRUE),
    (4, 3, '2025-04-08', 3500.00, 'pendiente', FALSE),
    (1, 7, '2025-04-09', 1899.00, 'procesando', FALSE);
