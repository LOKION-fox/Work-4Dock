CREATE SCHEMA IF NOT EXISTS nova;

CREATE TABLE IF NOT EXISTS nova.sales_monitoring (
    id SERIAL PRIMARY KEY,
    sale_date DATE NOT NULL,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(50) NOT NULL,
    quantity INTEGER NOT NULL,
    price NUMERIC(10, 2) NOT NULL,
    revenue NUMERIC(10, 2) GENERATED ALWAYS AS (quantity * price) STORED
);

INSERT INTO nova.sales_monitoring (
    sale_date,
    product_name,
    category,
    quantity,
    price
)
VALUES
('2026-05-01', 'Ноутбук Lenovo', 'Электроника', 2, 55000.00),
('2026-05-02', 'Мышь Logitech', 'Периферия', 8, 1200.00),
('2026-05-03', 'Клавиатура Redragon', 'Периферия', 5, 3500.00),
('2026-05-04', 'Монитор Samsung', 'Электроника', 3, 18000.00),
('2026-05-05', 'SSD Kingston 1TB', 'Комплектующие', 6, 7200.00),
('2026-05-06', 'Видеокарта RTX 4060', 'Комплектующие', 1, 39000.00),
('2026-05-07', 'Наушники HyperX', 'Периферия', 4, 6400.00),
('2026-05-08', 'Процессор Ryzen 5', 'Комплектующие', 2, 16500.00),
('2026-05-09', 'Оперативная память 16GB', 'Комплектующие', 7, 4200.00),
('2026-05-10', 'Принтер Canon', 'Офисная техника', 2, 14500.00),
('2026-05-11', 'Роутер TP-Link', 'Сетевое оборудование', 5, 2800.00),
('2026-05-12', 'Планшет Samsung', 'Электроника', 3, 24000.00),
('2026-05-13', 'Веб-камера A4Tech', 'Периферия', 6, 2100.00),
('2026-05-14', 'Жесткий диск Seagate', 'Комплектующие', 4, 5900.00),
('2026-05-15', 'Сканер Epson', 'Офисная техника', 1, 12500.00);

CREATE TABLE IF NOT EXISTS nova.temperature_monitoring (
    id SERIAL PRIMARY KEY,
    measure_date DATE NOT NULL,
    server_name VARCHAR(100) NOT NULL,
    cpu_temperature INTEGER NOT NULL,
    cpu_load INTEGER NOT NULL
);

INSERT INTO nova.temperature_monitoring (
    measure_date,
    server_name,
    cpu_temperature,
    cpu_load
)
VALUES
('2026-05-01', 'server-01', 45, 32),
('2026-05-02', 'server-01', 48, 37),
('2026-05-03', 'server-01', 51, 42),
('2026-05-04', 'server-01', 53, 46),
('2026-05-05', 'server-01', 56, 51),
('2026-05-06', 'server-01', 58, 55),
('2026-05-07', 'server-01', 61, 63),
('2026-05-08', 'server-01', 59, 57),
('2026-05-09', 'server-01', 55, 49),
('2026-05-10', 'server-01', 52, 44),
('2026-05-11', 'server-01', 50, 39),
('2026-05-12', 'server-01', 47, 35),
('2026-05-13', 'server-01', 49, 38),
('2026-05-14', 'server-01', 54, 47),
('2026-05-15', 'server-01', 57, 52);