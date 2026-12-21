CREATE DATABASE IF NOT EXISTS practice_db CHARACTER SET utf8mb4;
USE practice_db;

CREATE TABLE users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    role ENUM('admin','manager','client') DEFAULT 'client',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE services (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(200) NOT NULL,
    price_from DECIMAL(10,2),
    unit VARCHAR(20),
    category ENUM('balkony','okna','otdelka') NOT NULL
);

CREATE TABLE requests (
    id INT PRIMARY KEY AUTO_INCREMENT,
    client_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    service_id INT,
    message TEXT,
    status ENUM('new','processed','closed') DEFAULT 'new',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (service_id) REFERENCES services(id)
);

CREATE TABLE promotions (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(200) NOT NULL,
    discount_percent INT DEFAULT 0,
    valid_until DATE,
    is_active BOOLEAN DEFAULT TRUE
);

INSERT INTO services (name, price_from, unit, category) VALUES
('Холодное остекление балкона', 3330.00, 'м²', 'balkony'),
('Тёплое остекление (ПВХ)', 3690.00, 'м²', 'balkony'),
('Отделка балконов и лоджий', 8000.00, 'м²', 'otdelka'),
('Окно WHS-60', 4130.00, 'м²', 'okna'),
('Окно VEKA Euroline', 4130.00, 'м²', 'okna'),
('Окно VEKA Softline', 4130.00, 'м²', 'okna'),
('Окно VEKA Softline 82', 4130.00, 'м²', 'okna'),
('Окно WHS-72', 4130.00, 'м²', 'okna');

INSERT INTO users (username, password_hash, role) VALUES
('admin', '$2y$10$examplehash', 'admin'),
('manager_eraplast', '$2y$10$examplehash', 'manager');

INSERT INTO requests (client_name, phone, service_id, message) VALUES
('Вячеслав', '+7 982 900-00-01', 1, 'Остекление беседки на даче, нестандартная конструкция'),
('Сергей Алексеевич', '+7 982 900-00-02', 2, 'Остекление коттеджа, сложные конструкции'),
('Людмила Жданова', '+7 982 900-00-03', 3, 'Отделка лоджии под ключ, 5 м²');

INSERT INTO promotions (title, discount_percent, valid_until) VALUES
('Скидка 25% на окна и двери', 25, '2026-12-31'),
('Дизайн-проект в подарок', 0, '2026-12-31');