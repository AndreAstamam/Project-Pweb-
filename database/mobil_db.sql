USE mobil_db;
CREATE TABLE categories (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nama_kategori VARCHAR(255) NOT NULL,
    deskripsi TEXT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
);

CREATE TABLE products (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    category_id BIGINT UNSIGNED NOT NULL,
    nama_produk VARCHAR(255) NOT NULL,
    harga INT NOT NULL,
    gambar VARCHAR(255) NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE CASCADE
);

CREATE TABLE inquiries (
    id BIGINT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    product_id BIGINT UNSIGNED NOT NULL,
    nama_pengunjung VARCHAR(255) NOT NULL,
    no_whatsapp VARCHAR(20) NOT NULL,
    pesan TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    
    -- Pembuatan Relasi (Foreign Key) ke tabel products
    FOREIGN KEY (product_id) REFERENCES products(id) ON DELETE CASCADE
);

-- (Opsional) Masukkan beberapa data contoh atau "dummy" agar tabel tidak kosong
INSERT INTO categories (nama_kategori, deskripsi) VALUES 
('Motor Custom', 'Motor hasil custom bengkel American Naga Motor'),
('Sparepart', 'Suku cadang original dan custom'),
('Aksesoris', 'Perlengkapan berkendara dan aksesoris motor');

INSERT INTO products (category_id, nama_produk, harga) VALUES 
(1, 'Bobber Custom 250cc', 35000000),
(2, 'Knalpot Stainless Custom', 1500000),
(3, 'Helm Retro Kulit Sintetis', 450000);