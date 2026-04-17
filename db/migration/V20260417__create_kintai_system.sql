CREATE DATABASE IF NOT EXISTS kintai_system;
USE kintai_system;

CREATE TABLE users (
    id BIGINT NOT NULL AUTO_INCREMENT,
    employee_code VARCHAR(20) NOT NULL,
    name VARCHAR(50) NOT NULL,
    department VARCHAR(50) NOT NULL,
    role VARCHAR(20) NOT NULL,
    login_id VARCHAR(50) NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    UNIQUE KEY uk_users_employee_code (employee_code),
    UNIQUE KEY uk_users_login_id (login_id)
);

CREATE TABLE attendance (
    id BIGINT NOT NULL AUTO_INCREMENT,
    user_id BIGINT NOT NULL,
    work_date DATE NOT NULL,
    clock_in_at DATETIME NULL,
    break_start_at DATETIME NULL,
    break_end_at DATETIME NULL,
    clock_out_at DATETIME NULL,
    status VARCHAR(20) NOT NULL,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    CONSTRAINT fk_attendance_user
        FOREIGN KEY (user_id) REFERENCES users(id),
    UNIQUE KEY uk_attendance_user_date (user_id, work_date)
);

CREATE TABLE attendance_correction_history (
    id BIGINT NOT NULL AUTO_INCREMENT,
    attendance_id BIGINT NOT NULL,
    before_clock_in_at DATETIME NULL,
    before_break_start_at DATETIME NULL,
    before_break_end_at DATETIME NULL,
    before_clock_out_at DATETIME NULL,
    after_clock_in_at DATETIME NULL,
    after_break_start_at DATETIME NULL,
    after_break_end_at DATETIME NULL,
    after_clock_out_at DATETIME NULL,
    reason VARCHAR(200) NOT NULL,
    corrected_by BIGINT NOT NULL,
    corrected_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    CONSTRAINT fk_attendance_correction_history_attendance
        FOREIGN KEY (attendance_id) REFERENCES attendance(id),
    CONSTRAINT fk_attendance_correction_history_user
        FOREIGN KEY (corrected_by) REFERENCES users(id)
);

CREATE INDEX idx_users_login_id
    ON users (login_id);

CREATE INDEX idx_attendance_user_date
    ON attendance (user_id, work_date);

CREATE INDEX idx_attendance_work_date
    ON attendance (work_date);