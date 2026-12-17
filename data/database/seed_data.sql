USE movielibrary;

INSERT INTO roles (role_name)
VALUES ('admin'), ('user');

INSERT INTO users (username, email, password_hash, role_id)
VALUES
('admin', 'admin@example.com', '$argon2id$v=19$m=65536,t=3,p=4$wbkodQEx++eWd2+Bwo6l1g$AJOn07cZ3BXUJjrdWTHKPJy5bAyq3UrXq+auvXnvWng', (SELECT role_id FROM roles WHERE role_name = 'admin')),
('user', 'user@example.com', '$argon2id$v=19$m=65536,t=3,p=4$EfyyDjVI61Jvm5J1MgPXcQ$p+rAU9CYvCYcLfLAMQ3ofPaqwmfjoerYJhBLSn9JAms', (SELECT role_id FROM roles WHERE role_name = 'user')),
('movie_fan', 'movie_fan@example.com', '$argon2id$v=19$m=65536,t=3,p=4$0QrhkBHjOJmCnaGL+LcEJg$ZBhxlqvSiG8XjmGVe7kbuCo5776j4rF27p+LUuY2FO0', (SELECT role_id FROM roles WHERE role_name = 'user'));

INSERT INTO movies (title, director, release_year, rating, rating_status)
VALUES
('The Shawshank Redemption', 'Frank Darabont', 1994, 8.70, 'completed'),
('The Godfather', 'Francis Ford Coppola', 1972, 8.60, 'completed'),
('The Dark Knight', 'Christopher Nolan', 2008, 8.50, 'completed'),
('Inception', 'Christopher Nolan', 2010, 8.30, 'completed'),
('Interstellar', 'Christopher Nolan', 2014, 8.50, 'completed'),
('The Matrix', 'Lana Wachowski, Lilly Wachowski', 1999, 8.20, 'completed'),
('Pulp Fiction', 'Quentin Tarantino', 1994, 8.50, 'completed'),
('Forrest Gump', 'Robert Zemeckis', 1994, 8.50, 'completed'),
('Gladiator', 'Ridley Scott', 2000, 8.20, 'completed'),
('Titanic', 'James Cameron', 1997, 7.90, 'completed'),
('Avatar', 'James Cameron', 2009, 7.50, 'completed'),
('The Lord of the Rings: The Fellowship of the Ring', 'Peter Jackson', 2001, 8.40, 'completed'),
('The Lord of the Rings: The Two Towers', 'Peter Jackson', 2002, 8.40, 'completed'),
('The Lord of the Rings: The Return of the King', 'Peter Jackson', 2003, 8.50, 'completed'),
('The Green Mile', 'Frank Darabont', 1999, 8.50, 'completed'),
('The Room', 'Tommy Wiseau', 2003, 4.00, 'completed'),
('The Prestige', 'Christopher Nolan', 2006, NULL, 'pending'),
('The Departed', 'Martin Scorsese', 2006, NULL, 'pending'),
('Dune', 'Denis Villeneuve', 2021, NULL, 'pending'),
('Dune: Part Two', 'Denis Villeneuve', 2024, NULL, 'pending'),
('Oppenheimer', 'Christopher Nolan', 2023, NULL, 'pending'),
('The Grand Budapest Hotel', 'Wes Anderson', 2014, NULL, 'pending'),
('Blade Runner 2049', 'Denis Villeneuve', 2017, NULL, 'not_found'),
('The Martian', 'Ridley Scott', 2015, NULL, 'failed');