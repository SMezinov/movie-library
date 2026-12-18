DROP DATABASE IF EXISTS movielibrary;
CREATE DATABASE movielibrary
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE movielibrary;

SET default_storage_engine = InnoDB;

CREATE TABLE IF NOT EXISTS roles (
    role_id INT AUTO_INCREMENT PRIMARY KEY,
    role_name VARCHAR(20) NOT NULL UNIQUE
);

CREATE TABLE IF NOT EXISTS users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    email VARCHAR(255) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    role_id INT NOT NULL,
    is_blocked BOOLEAN NOT NULL DEFAULT FALSE,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    last_active_at DATETIME NULL,
    FOREIGN KEY (role_id) REFERENCES roles(role_id) ON DELETE RESTRICT
);

CREATE TABLE IF NOT EXISTS user_sessions (
    session_id CHAR(36) PRIMARY KEY,
    user_id INT NOT NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    expires_at DATETIME NOT NULL,
    FOREIGN KEY (user_id) REFERENCES users(user_id) ON DELETE CASCADE
);

CREATE TABLE IF NOT EXISTS movies (
    movie_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    director VARCHAR(255) NOT NULL,
    release_year SMALLINT UNSIGNED NOT NULL,
    rating DECIMAL(4,2) DEFAULT NULL,
    rating_status ENUM('pending', 'completed', 'not_found', 'failed') NOT NULL DEFAULT 'pending',
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    tmdb_id INT NULL,
    poster_path VARCHAR(255) NULL,
    backdrop_path VARCHAR(255) NULL,
    overview TEXT NULL,
    CHECK (CHAR_LENGTH(TRIM(title)) > 0),
    CHECK (release_year >= 1888),
    CHECK (rating BETWEEN 0 AND 10),
    CHECK ((rating_status = 'completed' AND rating IS NOT NULL) OR
           (rating_status <> 'completed' AND rating IS NULL))
);