USE savoria_db;

CREATE TABLE IF NOT EXISTS customers (
    id         INT AUTO_INCREMENT PRIMARY KEY,
    name       VARCHAR(100) NOT NULL,
    email      VARCHAR(150) UNIQUE,
    phone      VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS menu_items (
    id           INT AUTO_INCREMENT PRIMARY KEY,
    name         VARCHAR(150) NOT NULL,
    description  TEXT,
    category     ENUM('starters','mains','desserts','drinks') NOT NULL,
    price        DECIMAL(10,2) NOT NULL,
    is_veg       TINYINT(1) DEFAULT 1,
    is_available TINYINT(1) DEFAULT 1,
    created_at   TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS orders (
    id             INT AUTO_INCREMENT PRIMARY KEY,
    customer_id    INT,
    table_number   INT,
    status         ENUM('pending','confirmed','preparing','ready','served','billed','cancelled') DEFAULT 'pending',
    total_amount   DECIMAL(10,2) DEFAULT 0.00,
    payment_status ENUM('pending','paid','refunded') DEFAULT 'pending',
    ordered_at     TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (customer_id) REFERENCES customers(id) ON DELETE SET NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS order_items (
    id           INT AUTO_INCREMENT PRIMARY KEY,
    order_id     INT NOT NULL,
    menu_item_id INT NOT NULL,
    quantity     INT NOT NULL DEFAULT 1,
    unit_price   DECIMAL(10,2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
    FOREIGN KEY (menu_item_id) REFERENCES menu_items(id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS reservations (
    id               INT AUTO_INCREMENT PRIMARY KEY,
    customer_name    VARCHAR(100) NOT NULL,
    phone            VARCHAR(20) NOT NULL,
    email            VARCHAR(150),
    reservation_date DATE NOT NULL,
    reservation_time TIME NOT NULL,
    guests           INT NOT NULL DEFAULT 2,
    occasion         VARCHAR(100),
    special_requests TEXT,
    status           ENUM('pending','confirmed','seated','completed','cancelled') DEFAULT 'pending',
    created_at       TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS admin_users (
    id            INT AUTO_INCREMENT PRIMARY KEY,
    username      VARCHAR(50) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    email         VARCHAR(150) UNIQUE NOT NULL,
    role          ENUM('superadmin','manager','staff') DEFAULT 'staff',
    is_active     TINYINT(1) DEFAULT 1,
    created_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

INSERT IGNORE INTO menu_items (name, description, category, price, is_veg) VALUES
('Garden Harvest Salad', 'Seasonal greens, cherry tomatoes, balsamic glaze', 'starters', 320.00, 1),
('Truffle Mushroom Soup', 'Wild mushroom blend, truffle oil, cream', 'starters', 480.00, 1),
('Prawn Tempura', 'Tiger prawns, light batter, wasabi mayo', 'starters', 650.00, 0),
('Filet Mignon', '200g tenderloin, red wine jus, asparagus', 'mains', 1850.00, 0),
('Wild Mushroom Risotto', 'Arborio rice, porcini, parmesan', 'mains', 920.00, 1),
('Sea Bass en Papillote', 'Sea bass, lemon herb butter, fennel', 'mains', 1450.00, 0),
('Creme Brulee', 'Vanilla custard, caramelized sugar crust', 'desserts', 420.00, 1),
('Chocolate Fondant', 'Dark chocolate cake, liquid centre', 'desserts', 520.00, 1),
('Specialty Coffee', 'Single-origin espresso, oat milk', 'drinks', 280.00, 1),
('Signature Mocktail', 'Seasonal fruits, herbs, sparkling water', 'drinks', 350.00, 1);
