-- CareerVerse Aptitude Preparation Module
-- MySQL Database Schema

USE careerverse_coding;

-- 1. Aptitude_Categories
CREATE TABLE IF NOT EXISTS Aptitude_Categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    icon VARCHAR(50) DEFAULT 'bi-calculator'
) ENGINE=InnoDB;

-- 2. Aptitude_Questions
CREATE TABLE IF NOT EXISTS Aptitude_Questions (
    question_id INT AUTO_INCREMENT PRIMARY KEY,
    category_id INT NOT NULL,
    question TEXT NOT NULL,
    option_a TEXT NOT NULL,
    option_b TEXT NOT NULL,
    option_c TEXT NOT NULL,
    option_d TEXT NOT NULL,
    correct_answer VARCHAR(10) NOT NULL,
    explanation TEXT,
    difficulty ENUM('Easy', 'Medium', 'Hard') NOT NULL DEFAULT 'Easy',
    FOREIGN KEY (category_id) REFERENCES Aptitude_Categories(category_id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- 3. Aptitude_Tests
CREATE TABLE IF NOT EXISTS Aptitude_Tests (
    test_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    category_id INT NULL,
    total_questions INT NOT NULL DEFAULT 15,
    duration INT NOT NULL DEFAULT 20, -- in minutes
    difficulty ENUM('Easy', 'Medium', 'Hard') NOT NULL DEFAULT 'Medium',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (category_id) REFERENCES Aptitude_Categories(category_id) ON DELETE SET NULL
) ENGINE=InnoDB;

-- 4. Aptitude_Results
CREATE TABLE IF NOT EXISTS Aptitude_Results (
    result_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id VARCHAR(100) NOT NULL,
    test_id INT NOT NULL,
    score FLOAT NOT NULL DEFAULT 0.0,
    total_questions INT NOT NULL DEFAULT 0,
    correct_answers INT NOT NULL DEFAULT 0,
    accuracy FLOAT NOT NULL DEFAULT 0.0,
    time_taken_seconds INT NOT NULL DEFAULT 0,
    answers_summary LONGTEXT,
    completed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (test_id) REFERENCES Aptitude_Tests(test_id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- 5. Aptitude_Progress
CREATE TABLE IF NOT EXISTS Aptitude_Progress (
    progress_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id VARCHAR(100) NOT NULL UNIQUE,
    total_tests INT NOT NULL DEFAULT 0,
    average_score FLOAT NOT NULL DEFAULT 0.0,
    accuracy_percentage FLOAT NOT NULL DEFAULT 0.0,
    last_active TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB;
