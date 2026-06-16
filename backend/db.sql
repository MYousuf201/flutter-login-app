CREATE DATABASE IF NOT EXISTS course_manager;
USE course_manager;

CREATE TABLE IF NOT EXISTS users (
  id INT AUTO_INCREMENT PRIMARY KEY,
  full_name VARCHAR(255) NOT NULL,
  email VARCHAR(255) NOT NULL UNIQUE,
  password VARCHAR(255) NOT NULL,
  gender VARCHAR(50) DEFAULT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE IF NOT EXISTS courses (
  id INT AUTO_INCREMENT PRIMARY KEY,
  title VARCHAR(255) NOT NULL,
  body TEXT NOT NULL,
  userId INT DEFAULT 1,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
  FOREIGN KEY (userId) REFERENCES users(id) ON DELETE CASCADE
);

INSERT IGNORE INTO users (full_name, email, password, gender) VALUES
('Demo User', 'demo@example.com', '$2a$10$dummyhashfordemopurposesonly12345678901234567890', 'male');

INSERT INTO courses (title, body, userId) VALUES
('Introduction to Flutter', 'Learn the basics of Flutter framework and Dart programming language.', 1),
('Mobile App Development', 'Build cross-platform mobile applications with Flutter.', 1),
('State Management in Flutter', 'Understand Provider, Riverpod, Bloc patterns for state management.', 1);
