-- ==========================================================
-- CareerVerse - Communication Skills Module Database Schema
-- Database: MySQL 8.0+ / MariaDB / Compatible with SQLAlchemy
-- ==========================================================

-- 1. Communication Categories
CREATE TABLE IF NOT EXISTS `Communication_Categories` (
    `category_id` INT AUTO_INCREMENT PRIMARY KEY,
    `category_name` VARCHAR(100) NOT NULL UNIQUE,
    `description` TEXT NULL,
    `icon` VARCHAR(50) DEFAULT 'bi-chat-dots',
    `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 2. Communication Activities
CREATE TABLE IF NOT EXISTS `Communication_Activities` (
    `activity_id` INT AUTO_INCREMENT PRIMARY KEY,
    `category_id` INT NOT NULL,
    `activity_name` VARCHAR(255) NOT NULL,
    `description` TEXT NOT NULL,
    `subcategory` VARCHAR(100) NOT NULL,
    `duration_minutes` INT DEFAULT 5,
    `difficulty` VARCHAR(20) DEFAULT 'Medium',
    `guidelines` TEXT NULL,
    `prompt_topics` TEXT NULL,
    `evaluation_rubric` TEXT NULL,
    `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT `fk_comm_activity_category`
        FOREIGN KEY (`category_id`) REFERENCES `Communication_Categories` (`category_id`)
        ON DELETE CASCADE ON UPDATE CASCADE,
    INDEX `idx_comm_activity_category` (`category_id`),
    INDEX `idx_comm_activity_subcategory` (`subcategory`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 3. Communication Sessions
CREATE TABLE IF NOT EXISTS `Communication_Sessions` (
    `session_id` INT AUTO_INCREMENT PRIMARY KEY,
    `user_id` VARCHAR(100) NOT NULL,
    `activity_id` INT NOT NULL,
    `status` VARCHAR(50) DEFAULT 'In_Progress',
    `submission_text` TEXT NULL,
    `duration_seconds` INT DEFAULT 0,
    `notes` TEXT NULL,
    `started_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
    `completed_at` DATETIME NULL,
    CONSTRAINT `fk_comm_session_activity`
        FOREIGN KEY (`activity_id`) REFERENCES `Communication_Activities` (`activity_id`)
        ON DELETE CASCADE ON UPDATE CASCADE,
    INDEX `idx_comm_session_user` (`user_id`),
    INDEX `idx_comm_session_status` (`status`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 4. Communication Results
CREATE TABLE IF NOT EXISTS `Communication_Results` (
    `result_id` INT AUTO_INCREMENT PRIMARY KEY,
    `session_id` INT NOT NULL UNIQUE,
    `user_id` VARCHAR(100) NOT NULL,
    `speaking_score` FLOAT DEFAULT 0.0,
    `gd_score` FLOAT DEFAULT 0.0,
    `presentation_score` FLOAT DEFAULT 0.0,
    `confidence_score` FLOAT DEFAULT 0.0,
    `overall_score` FLOAT DEFAULT 0.0,
    `readiness_level` VARCHAR(50) DEFAULT 'Intermediate',
    `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT `fk_comm_result_session`
        FOREIGN KEY (`session_id`) REFERENCES `Communication_Sessions` (`session_id`)
        ON DELETE CASCADE ON UPDATE CASCADE,
    INDEX `idx_comm_result_user` (`user_id`),
    INDEX `idx_comm_result_readiness` (`readiness_level`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;

-- 5. Communication Feedback
CREATE TABLE IF NOT EXISTS `Communication_Feedback` (
    `feedback_id` INT AUTO_INCREMENT PRIMARY KEY,
    `result_id` INT NOT NULL UNIQUE,
    `strengths` TEXT NULL,
    `weaknesses` TEXT NULL,
    `suggestions` TEXT NULL,
    `speaking_feedback` TEXT NULL,
    `gd_feedback` TEXT NULL,
    `presentation_feedback` TEXT NULL,
    `created_at` DATETIME DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT `fk_comm_feedback_result`
        FOREIGN KEY (`result_id`) REFERENCES `Communication_Results` (`result_id`)
        ON DELETE CASCADE ON UPDATE CASCADE,
    INDEX `idx_comm_feedback_result` (`result_id`)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_unicode_ci;
