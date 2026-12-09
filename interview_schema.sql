-- CareerVerse Mock Interview Module
-- MySQL Database Schema

USE careerverse_coding;

-- 1. Interview_Categories Table
CREATE TABLE IF NOT EXISTS Interview_Categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT
) ENGINE=InnoDB;

-- 2. Interview_Questions Table
CREATE TABLE IF NOT EXISTS Interview_Questions (
    question_id INT AUTO_INCREMENT PRIMARY KEY,
    category_id INT NOT NULL,
    topic VARCHAR(100) NOT NULL,
    question_text TEXT NOT NULL,
    difficulty_level ENUM('Easy', 'Medium', 'Hard') DEFAULT 'Medium',
    sample_answer_guide TEXT,
    expected_keywords VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_question_cat (category_id),
    INDEX idx_question_topic (topic),
    FOREIGN KEY (category_id) REFERENCES Interview_Categories(category_id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- 3. Interview_Sessions Table
CREATE TABLE IF NOT EXISTS Interview_Sessions (
    session_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id VARCHAR(100) NOT NULL,
    interview_type VARCHAR(50) NOT NULL,
    target_topic VARCHAR(100),
    total_questions INT DEFAULT 5,
    status ENUM('In_Progress', 'Completed') DEFAULT 'In_Progress',
    started_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    completed_at TIMESTAMP NULL,
    INDEX idx_session_user (user_id)
) ENGINE=InnoDB;

-- 4. Interview_Responses Table
CREATE TABLE IF NOT EXISTS Interview_Responses (
    response_id INT AUTO_INCREMENT PRIMARY KEY,
    session_id INT NOT NULL,
    question_id INT NOT NULL,
    answer_text TEXT NOT NULL,
    response_time_seconds INT DEFAULT 0,
    score FLOAT DEFAULT 0.0,
    eval_notes TEXT,
    INDEX idx_resp_session (session_id),
    FOREIGN KEY (session_id) REFERENCES Interview_Sessions(session_id) ON DELETE CASCADE,
    FOREIGN KEY (question_id) REFERENCES Interview_Questions(question_id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- 5. Interview_Results Table
CREATE TABLE IF NOT EXISTS Interview_Results (
    result_id INT AUTO_INCREMENT PRIMARY KEY,
    session_id INT NOT NULL,
    user_id VARCHAR(100) NOT NULL,
    technical_score FLOAT DEFAULT 0.0,
    hr_score FLOAT DEFAULT 0.0,
    communication_score FLOAT DEFAULT 0.0,
    confidence_score FLOAT DEFAULT 0.0,
    overall_score FLOAT DEFAULT 0.0,
    readiness_level ENUM('Beginner', 'Intermediate', 'Advanced') DEFAULT 'Intermediate',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_res_user (user_id),
    FOREIGN KEY (session_id) REFERENCES Interview_Sessions(session_id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- 6. Interview_Feedback Table
CREATE TABLE IF NOT EXISTS Interview_Feedback (
    feedback_id INT AUTO_INCREMENT PRIMARY KEY,
    result_id INT NOT NULL,
    strengths TEXT,
    weaknesses TEXT,
    suggestions TEXT,
    communication_feedback TEXT,
    technical_feedback TEXT,
    hr_feedback TEXT,
    FOREIGN KEY (result_id) REFERENCES Interview_Results(result_id) ON DELETE CASCADE
) ENGINE=InnoDB;
