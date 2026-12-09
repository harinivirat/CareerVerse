-- CareerVerse Portfolio Builder Module
-- MySQL Database Schema

USE careerverse_coding;

-- 1. Portfolios Table
CREATE TABLE IF NOT EXISTS Portfolios (
    portfolio_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id VARCHAR(100) NOT NULL UNIQUE,
    full_name VARCHAR(150) DEFAULT 'Student Candidate',
    email VARCHAR(150),
    phone VARCHAR(50),
    department VARCHAR(100) DEFAULT 'Computer Science & Engineering',
    year_of_study VARCHAR(50) DEFAULT 'Final Year',
    objective TEXT,
    resume_link VARCHAR(500),
    github_link VARCHAR(255),
    linkedin_link VARCHAR(255),
    website_link VARCHAR(255),
    completion_percentage FLOAT DEFAULT 0.0,
    profile_strength_score FLOAT DEFAULT 0.0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_portfolio_user (user_id)
) ENGINE=InnoDB;

-- 2. Skills Table
CREATE TABLE IF NOT EXISTS Portfolio_Skills (
    skill_id INT AUTO_INCREMENT PRIMARY KEY,
    portfolio_id INT,
    user_id VARCHAR(100) NOT NULL,
    skill_name VARCHAR(100) NOT NULL,
    skill_type ENUM('Technical', 'Soft') NOT NULL DEFAULT 'Technical',
    proficiency VARCHAR(50) DEFAULT 'Intermediate',
    INDEX idx_skill_user (user_id),
    FOREIGN KEY (portfolio_id) REFERENCES Portfolios(portfolio_id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- 3. Projects Table
CREATE TABLE IF NOT EXISTS Portfolio_Projects (
    project_id INT AUTO_INCREMENT PRIMARY KEY,
    portfolio_id INT,
    user_id VARCHAR(100) NOT NULL,
    project_title VARCHAR(255) NOT NULL,
    description TEXT NOT NULL,
    technologies VARCHAR(255) NOT NULL,
    project_link VARCHAR(500),
    github_link VARCHAR(500),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_project_user (user_id),
    FOREIGN KEY (portfolio_id) REFERENCES Portfolios(portfolio_id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- 4. Certifications Table
CREATE TABLE IF NOT EXISTS Portfolio_Certifications (
    certification_id INT AUTO_INCREMENT PRIMARY KEY,
    portfolio_id INT,
    user_id VARCHAR(100) NOT NULL,
    certification_name VARCHAR(255) NOT NULL,
    organization VARCHAR(255) NOT NULL,
    completion_date VARCHAR(50),
    credential_url VARCHAR(500),
    INDEX idx_cert_user (user_id),
    FOREIGN KEY (portfolio_id) REFERENCES Portfolios(portfolio_id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- 5. Achievements Table
CREATE TABLE IF NOT EXISTS Portfolio_Achievements (
    achievement_id INT AUTO_INCREMENT PRIMARY KEY,
    portfolio_id INT,
    user_id VARCHAR(100) NOT NULL,
    achievement_title VARCHAR(255) NOT NULL,
    description TEXT NOT NULL,
    date_earned VARCHAR(50),
    INDEX idx_achieve_user (user_id),
    FOREIGN KEY (portfolio_id) REFERENCES Portfolios(portfolio_id) ON DELETE CASCADE
) ENGINE=InnoDB;

-- 6. Education Table
CREATE TABLE IF NOT EXISTS Portfolio_Education (
    education_id INT AUTO_INCREMENT PRIMARY KEY,
    portfolio_id INT,
    user_id VARCHAR(100) NOT NULL,
    degree VARCHAR(150) NOT NULL,
    institution VARCHAR(255) NOT NULL,
    department VARCHAR(100),
    year_of_study VARCHAR(50),
    cgpa VARCHAR(20),
    INDEX idx_edu_user (user_id),
    FOREIGN KEY (portfolio_id) REFERENCES Portfolios(portfolio_id) ON DELETE CASCADE
) ENGINE=InnoDB;
