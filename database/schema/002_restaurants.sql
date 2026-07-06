CREATE TABLE restaurants (
     restaurant_id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,

     name VARCHAR(150) NOT NULL,
     slug VARCHAR(150) NOT NULL UNIQUE,

     description TEXT DEFAULT NULL,
     slogan VARCHAR(200) DEFAULT NULL,

     phone VARCHAR(30) DEFAULT NULL,
     whatsapp VARCHAR(30) DEFAULT NULL,
     email VARCHAR(150) DEFAULT NULL,

     address TEXT DEFAULT NULL,
     city VARCHAR(100) DEFAULT NULL,
     state VARCHAR(100) DEFAULT NULL,
     country VARCHAR(100) NOT NULL DEFAULT 'Mexico',

     logo_path VARCHAR(255) DEFAULT NULL,
     cover_image_path VARCHAR(255) DEFAULT NULL,

     status ENUM('active', 'inactive', 'suspended') NOT NULL DEFAULT 'active',

     created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
     updated_at DATETIME DEFAULT NULL,

     INDEX idx_restaurants_slug (slug),
     INDEX idx_restaurants_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;