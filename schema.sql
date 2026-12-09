-- CareerVerse Coding Practice Platform
-- MySQL Database Schema

CREATE DATABASE IF NOT EXISTS careerverse_coding CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE careerverse_coding;

-- 1. Coding_Languages
CREATE TABLE IF NOT EXISTS Coding_Languages (
    language_id INT AUTO_INCREMENT PRIMARY KEY,
    language_name VARCHAR(50) NOT NULL UNIQUE,
    compiler_version VARCHAR(50) DEFAULT 'Latest',
    file_extension VARCHAR(10) DEFAULT '.txt',
    starter_template TEXT
) ENGINE=InnoDB;

-- 2. Coding_Categories
CREATE TABLE IF NOT EXISTS Coding_Categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE,
    tier ENUM('Beginner', 'Intermediate', 'Advanced') NOT NULL DEFAULT 'Beginner',
    description TEXT
) ENGINE=InnoDB;

-- 3. Coding_Questions
CREATE TABLE IF NOT EXISTS Coding_Questions (
    question_id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    description TEXT NOT NULL,
    constraints TEXT,
    sample_input TEXT,
    sample_output TEXT,
    explanation TEXT,
    difficulty ENUM('Easy', 'Medium', 'Hard') NOT NULL DEFAULT 'Easy',
    category_id INT NOT NULL,
    language_id INT NULL,
    hint_1 TEXT,
    hint_2 TEXT,
    hint_3 TEXT,
    solution_explanation TEXT,
    time_complexity VARCHAR(50) DEFAULT 'O(n)',
    space_complexity VARCHAR(50) DEFAULT 'O(1)',
    tags VARCHAR(255) DEFAULT 'DSA',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (category_id) REFERENCES Coding_Categories(category_id) ON DELETE CASCADE,
    FOREIGN KEY (language_id) REFERENCES Coding_Languages(language_id) ON DELETE SET NULL
) ENGINE=InnoDB;

-- 4. Coding_Test_Cases
CREATE TABLE IF NOT EXISTS Coding_Test_Cases (
    testcase_id INT AUTO_INCREMENT PRIMARY KEY,
    question_id INT NOT NULL,
    input_data TEXT NOT NULL,
    expected_output TEXT NOT NULL,
    visibility ENUM('public', 'hidden') NOT NULL DEFAULT 'public',
    FOREIGN KEY (question_id) REFERENCES Coding_Questions(question_id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- 5. Coding_Submissions
CREATE TABLE IF NOT EXISTS Coding_Submissions (
    submission_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id VARCHAR(100) NOT NULL,
    question_id INT NOT NULL,
    language_id INT NOT NULL,
    code LONGTEXT NOT NULL,
    status ENUM('Accepted', 'Wrong Answer', 'Time Limit Exceeded', 'Compilation Error', 'Runtime Error') NOT NULL,
    score INT NOT NULL DEFAULT 0,
    passed_cases INT NOT NULL DEFAULT 0,
    total_cases INT NOT NULL DEFAULT 0,
    runtime_ms FLOAT DEFAULT 0.0,
    memory_kb FLOAT DEFAULT 0.0,
    submitted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (question_id) REFERENCES Coding_Questions(question_id) ON DELETE CASCADE,
    FOREIGN KEY (language_id) REFERENCES Coding_Languages(language_id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- 6. Coding_Progress
CREATE TABLE IF NOT EXISTS Coding_Progress (
    progress_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id VARCHAR(100) NOT NULL UNIQUE,
    total_solved INT NOT NULL DEFAULT 0,
    total_attempted INT NOT NULL DEFAULT 0,
    success_rate FLOAT NOT NULL DEFAULT 0.0,
    last_active TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- 7. Coding_Achievements
CREATE TABLE IF NOT EXISTS Coding_Achievements (
    achievement_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id VARCHAR(100) NOT NULL,
    badge_name VARCHAR(100) NOT NULL,
    badge_description TEXT,
    icon VARCHAR(100) DEFAULT 'bi-award',
    earned_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY user_badge (user_id, badge_name)
) ENGINE=InnoDB;

-- 8. Coding_Leaderboard
CREATE TABLE IF NOT EXISTS Coding_Leaderboard (
    leaderboard_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id VARCHAR(100) NOT NULL,
    user_name VARCHAR(150) NOT NULL,
    avatar VARCHAR(255),
    department VARCHAR(100),
    score INT NOT NULL DEFAULT 0,
    ranking INT NOT NULL DEFAULT 1,
    period ENUM('daily', 'weekly', 'monthly', 'all_time') NOT NULL DEFAULT 'all_time'
) ENGINE=InnoDB;

-- 9. Coding_Streaks
CREATE TABLE IF NOT EXISTS Coding_Streaks (
    streak_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id VARCHAR(100) NOT NULL UNIQUE,
    current_streak INT NOT NULL DEFAULT 0,
    longest_streak INT NOT NULL DEFAULT 0,
    last_practiced_date DATE
) ENGINE=InnoDB;

-- 10. Coding_Drafts
CREATE TABLE IF NOT EXISTS Coding_Drafts (
    draft_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id VARCHAR(100) NOT NULL,
    question_id INT NOT NULL,
    language_id INT NOT NULL,
    code LONGTEXT NOT NULL,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    UNIQUE KEY user_q_lang (user_id, question_id, language_id)
) ENGINE=InnoDB;
