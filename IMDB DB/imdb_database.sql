
-- Create Database
USE IMDB;

-- =========================
-- Movies Table
-- =========================
CREATE TABLE movies (
    movie_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(150) NOT NULL,
    release_year YEAR,
    duration INT,
    language VARCHAR(50)
);

-- =========================
-- Media Table
-- Movie can have multiple images/videos
-- =========================
CREATE TABLE media (
    media_id INT AUTO_INCREMENT PRIMARY KEY,
    movie_id INT,
    media_type VARCHAR(20),
    media_url VARCHAR(255),
    FOREIGN KEY (movie_id) REFERENCES movies(movie_id)
);

-- =========================
-- Genres Table
-- =========================
CREATE TABLE genres (
    genre_id INT AUTO_INCREMENT PRIMARY KEY,
    genre_name VARCHAR(50)
);

-- =========================
-- Movie-Genre (Many-to-Many)
-- =========================
CREATE TABLE movie_genres (
    movie_id INT,
    genre_id INT,
    PRIMARY KEY(movie_id, genre_id),
    FOREIGN KEY(movie_id) REFERENCES movies(movie_id),
    FOREIGN KEY(genre_id) REFERENCES genres(genre_id)
);

-- =========================
-- Users Table
-- =========================
CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(100),
    email VARCHAR(150)
);

-- =========================
-- Reviews Table
-- Movie can have multiple reviews
-- =========================
CREATE TABLE reviews (
    review_id INT AUTO_INCREMENT PRIMARY KEY,
    movie_id INT,
    user_id INT,
    rating DECIMAL(3,1),
    review_text TEXT,
    FOREIGN KEY(movie_id) REFERENCES movies(movie_id),
    FOREIGN KEY(user_id) REFERENCES users(user_id)
);

-- =========================
-- Artists Table
-- =========================
CREATE TABLE artists (
    artist_id INT AUTO_INCREMENT PRIMARY KEY,
    artist_name VARCHAR(100)
);

-- =========================
-- Skills Table
-- =========================
CREATE TABLE skills (
    skill_id INT AUTO_INCREMENT PRIMARY KEY,
    skill_name VARCHAR(50)
);

-- =========================
-- Artist Skills (Many skills per artist)
-- =========================
CREATE TABLE artist_skills (
    artist_id INT,
    skill_id INT,
    PRIMARY KEY(artist_id, skill_id),
    FOREIGN KEY(artist_id) REFERENCES artists(artist_id),
    FOREIGN KEY(skill_id) REFERENCES skills(skill_id)
);

-- =========================
-- Roles Table
-- =========================
CREATE TABLE roles (
    role_id INT AUTO_INCREMENT PRIMARY KEY,
    role_name VARCHAR(50)
);

-- =========================
-- Artist Roles in Movie
-- Artist can perform multiple roles
-- =========================
CREATE TABLE movie_artist_roles (
    movie_id INT,
    artist_id INT,
    role_id INT,
    PRIMARY KEY(movie_id, artist_id, role_id),
    FOREIGN KEY(movie_id) REFERENCES movies(movie_id),
    FOREIGN KEY(artist_id) REFERENCES artists(artist_id),
    FOREIGN KEY(role_id) REFERENCES roles(role_id)
);

-- =========================
-- Insert Sample Data
-- =========================

INSERT INTO movies(title, release_year, duration, language)
VALUES
('Inception',2010,148,'English'),
('3 Idiots',2009,170,'Hindi');

INSERT INTO media(movie_id, media_type, media_url)
VALUES
(1,'Image','inception.jpg'),
(1,'Video','inception_trailer.mp4'),
(2,'Image','3idiots.jpg');

INSERT INTO genres(genre_name)
VALUES
('Sci-Fi'),
('Drama'),
('Comedy');

INSERT INTO movie_genres(movie_id,genre_id)
VALUES
(1,1),
(2,2),
(2,3);

INSERT INTO users(username,email)
VALUES
('gayatri','gayatri@email.com'),
('rahul','rahul@email.com');

INSERT INTO reviews(movie_id,user_id,rating,review_text)
VALUES
(1,1,9.0,'Amazing movie'),
(2,2,8.5,'Very inspiring');

INSERT INTO artists(artist_name)
VALUES
('Leonardo DiCaprio'),
('Aamir Khan');

INSERT INTO skills(skill_name)
VALUES
('Acting'),
('Directing'),
('Singing');

INSERT INTO artist_skills
VALUES
(1,1),
(2,1),
(2,3);

INSERT INTO roles(role_name)
VALUES
('Actor'),
('Director');

INSERT INTO movie_artist_roles
VALUES
(1,1,1),
(2,2,1);