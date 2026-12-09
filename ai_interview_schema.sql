-- ==========================================================
-- CareerVerse - AI-Powered Interactive Mock Interview Module
-- Database: MySQL 8.0+ / MariaDB / Compatible with SQLAlchemy
-- ==========================================================

-- 1. Interview_Sessions Table
CREATE TABLE IF NOT EXISTS `Interview_Sessions` (
    `session_id` INT AUTO_INCREMENT PRIMARY KEY,
    `user_id` VARCHAR(100) NOT NULL,
    `interview_type` VARCHAR(50) NOT NULL, -- 'Technical' or 'HR'
    `target_role` VARCHAR(100) DEFAULT 'Software Developer',
    `target_topic` VARCHAR(100) DEFAULT 'Full Stack',
    `difficulty` VARCHAR(20) DEFAULT 'Medium',
    `status` VARCHAR(50) DEFAULT 'In_Progress', -- 'In_Progress', 'Completed'
    `started_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
    `completed_at` DATETIME NULL,
    INDEX `idx_ai_session_user` (`user_id`),
    INDEX `idx_ai_session_type` (`interview_type`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 2. Interview_Questions Table (Dynamic & Adaptive per Session)
CREATE TABLE IF NOT EXISTS `Interview_Questions` (
    `question_id` INT AUTO_INCREMENT PRIMARY KEY,
    `session_id` INT NOT NULL,
    `question_text` TEXT NOT NULL,
    `difficulty` VARCHAR(20) DEFAULT 'Medium', -- 'Easy', 'Medium', 'Hard'
    `topic` VARCHAR(100) DEFAULT 'General',
    `is_follow_up` BOOLEAN DEFAULT FALSE,
    `parent_question_id` INT NULL,
    `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT `fk_ai_question_session`
        FOREIGN KEY (`session_id`) REFERENCES `Interview_Sessions` (`session_id`)
        ON DELETE CASCADE ON UPDATE CASCADE,
    INDEX `idx_ai_question_session` (`session_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 3. Interview_Responses Table
CREATE TABLE IF NOT EXISTS `Interview_Responses` (
    `response_id` INT AUTO_INCREMENT PRIMARY KEY,
    `question_id` INT NOT NULL,
    `answer_text` TEXT NOT NULL,
    `submitted_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT `fk_ai_response_question`
        FOREIGN KEY (`question_id`) REFERENCES `Interview_Questions` (`question_id`)
        ON DELETE CASCADE ON UPDATE CASCADE,
    INDEX `idx_ai_response_question` (`question_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 4. Interview_Evaluation Table (Per-Answer Deep Evaluation)
CREATE TABLE IF NOT EXISTS `Interview_Evaluation` (
    `evaluation_id` INT AUTO_INCREMENT PRIMARY KEY,
    `response_id` INT NOT NULL UNIQUE,
    `technical_score` FLOAT DEFAULT 0.0,
    `communication_score` FLOAT DEFAULT 0.0,
    `confidence_score` FLOAT DEFAULT 0.0,
    `relevance_score` FLOAT DEFAULT 0.0,
    `completeness_score` FLOAT DEFAULT 0.0,
    `feedback` TEXT NULL,
    `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT `fk_ai_eval_response`
        FOREIGN KEY (`response_id`) REFERENCES `Interview_Responses` (`response_id`)
        ON DELETE CASCADE ON UPDATE CASCADE,
    INDEX `idx_ai_eval_response` (`response_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 5. Interview_Results Table (Session Overall Scorecard & Readiness)
CREATE TABLE IF NOT EXISTS `Interview_Results` (
    `result_id` INT AUTO_INCREMENT PRIMARY KEY,
    `session_id` INT NOT NULL UNIQUE,
    `user_id` VARCHAR(100) NOT NULL,
    `overall_score` FLOAT DEFAULT 0.0,
    `readiness_score` FLOAT DEFAULT 0.0,
    `readiness_level` VARCHAR(50) DEFAULT 'Intermediate', -- 'Beginner', 'Intermediate', 'Advanced', 'Placement Ready'
    `technical_score` FLOAT DEFAULT 0.0,
    `hr_score` FLOAT DEFAULT 0.0,
    `communication_score` FLOAT DEFAULT 0.0,
    `confidence_score` FLOAT DEFAULT 0.0,
    `problem_solving_score` FLOAT DEFAULT 0.0,
    `strengths` TEXT NULL,
    `weaknesses` TEXT NULL,
    `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT `fk_ai_result_session`
        FOREIGN KEY (`session_id`) REFERENCES `Interview_Sessions` (`session_id`)
        ON DELETE CASCADE ON UPDATE CASCADE,
    INDEX `idx_ai_result_session` (`session_id`),
    INDEX `idx_ai_result_user` (`user_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 6. Interview_Recommendations Table
CREATE TABLE IF NOT EXISTS `Interview_Recommendations` (
    `recommendation_id` INT AUTO_INCREMENT PRIMARY KEY,
    `result_id` INT NOT NULL,
    `recommendation_text` TEXT NOT NULL,
    `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT `fk_ai_rec_result`
        FOREIGN KEY (`result_id`) REFERENCES `Interview_Results` (`result_id`)
        ON DELETE CASCADE ON UPDATE CASCADE,
    INDEX `idx_ai_rec_result` (`result_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
