-- ABC Insurance Protection Plan Database Setup
-- Run: mysql -u root -p < database.sql

DROP DATABASE IF EXISTS protection_plan_db;
CREATE DATABASE protection_plan_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE protection_plan_db;

CREATE TABLE users (
    user_id    INT AUTO_INCREMENT PRIMARY KEY,
    username   VARCHAR(50)  NOT NULL UNIQUE,
    password   VARCHAR(255) NOT NULL,
    full_name  VARCHAR(100) NOT NULL,
    email      VARCHAR(100) NOT NULL UNIQUE,
    cellphone  VARCHAR(20)  NOT NULL,
    address    VARCHAR(255),
    role       ENUM('customer','admin') DEFAULT 'customer',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE product_catalog (
    catalog_id   INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    model        VARCHAR(100),
    category     VARCHAR(50),
    description  TEXT
);

CREATE TABLE registered_products (
    reg_id        INT AUTO_INCREMENT PRIMARY KEY,
    user_id       INT NOT NULL,
    catalog_id    INT NOT NULL,
    serial_no     VARCHAR(100) NOT NULL,
    purchase_date DATE NOT NULL,
    registered_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id)    REFERENCES users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (catalog_id) REFERENCES product_catalog(catalog_id)
);

CREATE TABLE claims (
    claim_id      INT AUTO_INCREMENT PRIMARY KEY,
    reg_id        INT NOT NULL,
    date_of_claim DATE NOT NULL,
    description   TEXT NOT NULL,
    status        ENUM('pending','approved','rejected') DEFAULT 'pending',
    submitted_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (reg_id) REFERENCES registered_products(reg_id) ON DELETE CASCADE
);

-- Admin: password = Admin@123
INSERT INTO users (username,password,full_name,email,cellphone,role) VALUES
('admin', SHA2('Admin@123',256), 'System Administrator','admin@abc.com','0000000000','admin');

-- Sample catalog
INSERT INTO product_catalog (product_name,model,category,description) VALUES
('Samsung Smart TV','QN55Q80C','TV','4K QLED 55-inch Smart TV'),
('LG OLED TV','C3 Series','TV','65-inch OLED evo TV'),
('Sony Camera','Alpha A7 III','Camera','Full-frame mirrorless camera'),
('Canon DSLR','EOS Rebel T8i','Camera','Digital SLR 24.1MP'),
('iPhone 15','A3092','Cellphone','Apple iPhone 15 128GB'),
('Samsung Galaxy S24','SM-S921B','Cellphone','Samsung flagship phone'),
('iPad Pro','M2 Chip','Tablet','Apple iPad Pro 12.9-inch'),
('Samsung Galaxy Tab','S9 Ultra','Tablet','Android tablet 14.6-inch'),
('Sony Headphones','WH-1000XM5','Audio','Noise-cancelling headphones'),
('MacBook Pro','M3 14-inch','Laptop','Apple MacBook Pro M3'),
('Dell XPS Laptop','XPS 15 9530','Laptop','Dell premium laptop'),
('PlayStation 5','CFI-1215A','Gaming','Sony PlayStation 5 console');

-- Sample customer: password = Test@123
INSERT INTO users (username,password,full_name,email,cellphone,address,role) VALUES
('john_doe', SHA2('Test@123',256),'John Doe','john@email.com','4161234567','123 Main St, Toronto, ON','customer');

-- Sample registered products for john_doe (user_id=2)
INSERT INTO registered_products (user_id,catalog_id,serial_no,purchase_date) VALUES
(2,5,'SN-IPH15-001234','2023-09-20'),
(2,1,'SN-SAMTV-005678','2022-12-01');

-- Sample claims
INSERT INTO claims (reg_id,date_of_claim,description,status) VALUES
(1,'2024-02-10','Screen cracked after accidental drop.','approved'),
(1,'2024-06-15','Battery drains within 2 hours of full charge.','pending'),
(2,'2024-01-20','TV shows horizontal lines across the screen.','rejected');

SELECT 'Database setup complete!' AS message;
