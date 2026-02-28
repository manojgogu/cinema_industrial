-- ============================================================
-- Cinema & Film Industry Portal — Database Schema
-- BCNF Normalized | MySQL 8.0+
-- ============================================================

CREATE DATABASE IF NOT EXISTS cinema_film_db;
USE cinema_film_db;

-- -----------------------------------------------
-- 1. Users
-- -----------------------------------------------
CREATE TABLE IF NOT EXISTS users (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    name        VARCHAR(100)    NOT NULL,
    email       VARCHAR(150)    NOT NULL UNIQUE,
    password_hash VARCHAR(64)   NOT NULL,  -- SHA-256 hex
    role        ENUM('user','admin') NOT NULL DEFAULT 'user',
    created_at  TIMESTAMP       DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- -----------------------------------------------
-- 2. Genres
-- -----------------------------------------------
CREATE TABLE IF NOT EXISTS genres (
    id   INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE
) ENGINE=InnoDB;

-- -----------------------------------------------
-- 3. Movies
-- -----------------------------------------------
CREATE TABLE IF NOT EXISTS movies (
    id           INT AUTO_INCREMENT PRIMARY KEY,
    title        VARCHAR(200)   NOT NULL,
    director     VARCHAR(150),
    release_year INT,
    duration     INT,               -- minutes
    synopsis     TEXT,
    poster_url   VARCHAR(500),
    rating       DECIMAL(3,1)   DEFAULT 0.0,
    created_at   TIMESTAMP      DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- -----------------------------------------------
-- 4. Movie ↔ Genre (M:N)
-- -----------------------------------------------
CREATE TABLE IF NOT EXISTS movie_genres (
    movie_id INT NOT NULL,
    genre_id INT NOT NULL,
    PRIMARY KEY (movie_id, genre_id),
    FOREIGN KEY (movie_id) REFERENCES movies(id) ON DELETE CASCADE,
    FOREIGN KEY (genre_id) REFERENCES genres(id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- -----------------------------------------------
-- 5. Reviews
-- -----------------------------------------------
CREATE TABLE IF NOT EXISTS reviews (
    id         INT AUTO_INCREMENT PRIMARY KEY,
    user_id    INT NOT NULL,
    movie_id   INT NOT NULL,
    rating     INT CHECK (rating BETWEEN 1 AND 5),
    comment    TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id)  REFERENCES users(id)  ON DELETE CASCADE,
    FOREIGN KEY (movie_id) REFERENCES movies(id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- -----------------------------------------------
-- 6. Theaters
-- -----------------------------------------------
CREATE TABLE IF NOT EXISTS theaters (
    id       INT AUTO_INCREMENT PRIMARY KEY,
    name     VARCHAR(150)  NOT NULL,
    location VARCHAR(300),
    capacity INT           DEFAULT 100
) ENGINE=InnoDB;

-- -----------------------------------------------
-- 7. Showtimes
-- -----------------------------------------------
CREATE TABLE IF NOT EXISTS showtimes (
    id         INT AUTO_INCREMENT PRIMARY KEY,
    movie_id   INT NOT NULL,
    theater_id INT NOT NULL,
    show_date  DATE NOT NULL,
    show_time  TIME NOT NULL,
    price      DECIMAL(8,2) DEFAULT 0.00,
    FOREIGN KEY (movie_id)   REFERENCES movies(id)   ON DELETE CASCADE,
    FOREIGN KEY (theater_id) REFERENCES theaters(id)  ON DELETE CASCADE
) ENGINE=InnoDB;

-- -----------------------------------------------
-- 8. Bookings
-- -----------------------------------------------
CREATE TABLE IF NOT EXISTS bookings (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    user_id     INT NOT NULL,
    showtime_id INT NOT NULL,
    seats       INT NOT NULL DEFAULT 1,
    total_price DECIMAL(10,2) NOT NULL,
    booked_at   TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id)     REFERENCES users(id)     ON DELETE CASCADE,
    FOREIGN KEY (showtime_id) REFERENCES showtimes(id) ON DELETE CASCADE
) ENGINE=InnoDB;


-- ============================================================
-- Seed Data
-- ============================================================

-- Admin user  (password: admin123 → SHA-256)
INSERT INTO users (name, email, password_hash, role) VALUES
('Admin', 'admin@cinemafilm.com', '240be518fabd2724ddb6f04eeb1da5967448d7e831c08c8fa822809f74c720a9', 'admin');

-- Sample user (password: user123 → SHA-256)
INSERT INTO users (name, email, password_hash, role) VALUES
('John Doe', 'john@example.com', '96cae35ce8a9b0244178bf28e4966c2ce1b8385723a96a6b838858cdd6ca0a1e', 'user');

-- Genres
INSERT INTO genres (name) VALUES
('Action'), ('Drama'), ('Comedy'), ('Sci-Fi'), ('Thriller'),
('Romance'), ('Horror'), ('Animation');

-- Movies
INSERT INTO movies (title, director, release_year, duration, synopsis, poster_url, rating) VALUES
('Inception',          'Christopher Nolan', 2010, 148, 'A thief who steals corporate secrets through dream-sharing technology is given the inverse task of planting an idea into the mind of a C.E.O.', 'https://image.tmdb.org/t/p/w500/9gk7adHYeDvHkCSEhnieBIGOXdn.jpg', 8.8),
('The Dark Knight',    'Christopher Nolan', 2008, 152, 'When the menace known as the Joker wreaks havoc on Gotham, Batman must accept one of the greatest psychological and physical tests.', 'https://image.tmdb.org/t/p/w500/qJ2tW6WMUDux911BTUgME1SApsW.jpg', 9.0),
('Interstellar',       'Christopher Nolan', 2014, 169, 'A team of explorers travel through a wormhole in space in an attempt to ensure humanity\'s survival.', 'https://image.tmdb.org/t/p/w500/gEU2QniE6E77NI6lCU6MxlNBvIx.jpg', 8.6),
('Parasite',           'Bong Joon-ho',      2019, 132, 'Greed and class discrimination threaten the newly formed symbiotic relationship between the wealthy Park family and the destitute Kim clan.', 'https://image.tmdb.org/t/p/w500/7IiTTgloJzvGI1TAYymCfbfl3vT.jpg', 8.5),
('Spider-Man: No Way Home', 'Jon Watts',    2021, 148, 'With Spider-Man\'s identity now revealed, Peter asks Doctor Strange for help. When a spell goes wrong, dangerous foes from other worlds start to appear.', 'https://image.tmdb.org/t/p/w500/1g0dhYtq4irTY1GPXvft6k4YLjm.jpg', 8.3),
('Dune',               'Denis Villeneuve',  2021, 155, 'Feature adaptation of Frank Herbert\'s science fiction novel about the son of a noble family trying to avenge his father\'s death.', 'https://image.tmdb.org/t/p/w500/d5NXSklXo0qyIYkgV94XAgMIckC.jpg', 8.0);

-- Movie-Genre associations
INSERT INTO movie_genres (movie_id, genre_id) VALUES
(1, 1), (1, 4), (1, 5),   -- Inception: Action, Sci-Fi, Thriller
(2, 1), (2, 5),           -- Dark Knight: Action, Thriller
(3, 4), (3, 2),           -- Interstellar: Sci-Fi, Drama
(4, 2), (4, 5),           -- Parasite: Drama, Thriller
(5, 1), (5, 4),           -- Spider-Man: Action, Sci-Fi
(6, 4), (6, 2);           -- Dune: Sci-Fi, Drama

-- Theaters
INSERT INTO theaters (name, location, capacity) VALUES
('CinePlex Grand',     '123 Main Street, Downtown',     300),
('StarLight Cinemas',  '456 Park Avenue, Uptown',       200),
('IMAX Experience',    '789 Tech Boulevard, Midtown',   150);

-- Showtimes (future dates)
INSERT INTO showtimes (movie_id, theater_id, show_date, show_time, price) VALUES
(1, 1, '2026-03-01', '14:00:00', 12.50),
(1, 1, '2026-03-01', '18:30:00', 15.00),
(2, 2, '2026-03-01', '15:00:00', 13.00),
(3, 3, '2026-03-02', '19:00:00', 18.00),
(4, 1, '2026-03-02', '16:00:00', 11.00),
(5, 2, '2026-03-03', '20:00:00', 14.50),
(6, 3, '2026-03-03', '17:30:00', 17.50);

-- Sample reviews
INSERT INTO reviews (user_id, movie_id, rating, comment) VALUES
(2, 1, 5, 'Mind-blowing! The layers of dreams within dreams kept me on the edge of my seat.'),
(2, 2, 5, 'Heath Ledger\'s Joker is one of the greatest performances in cinema history.'),
(2, 3, 4, 'Beautiful visuals and a touching story about love transcending dimensions.');
