-- MySQL 8.x initialization script for the CRUD practice project.
-- Execute this file as a user that has permission to create databases.

DROP DATABASE IF EXISTS library_borrowing;
CREATE DATABASE library_borrowing
    DEFAULT CHARACTER SET utf8mb4
    DEFAULT COLLATE utf8mb4_0900_ai_ci;

USE library_borrowing;

CREATE TABLE books (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    title VARCHAR(120) NOT NULL COMMENT '书名',
    author VARCHAR(80) NOT NULL COMMENT '作者',
    isbn VARCHAR(20) NOT NULL COMMENT 'ISBN',
    category VARCHAR(50) NOT NULL COMMENT '分类',
    total_count INT UNSIGNED NOT NULL DEFAULT 0 COMMENT '总库存',
    available_count INT UNSIGNED NOT NULL DEFAULT 0 COMMENT '可借库存',
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    UNIQUE KEY uk_books_isbn (isbn),
    KEY idx_books_title (title),
    KEY idx_books_author (author),
    KEY idx_books_category (category),
    CONSTRAINT chk_books_count CHECK (available_count <= total_count)
) ENGINE = InnoDB COMMENT = '图书';

CREATE TABLE readers (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    name VARCHAR(60) NOT NULL COMMENT '姓名',
    phone VARCHAR(30) NOT NULL COMMENT '手机号',
    email VARCHAR(120) DEFAULT NULL COMMENT '邮箱',
    status VARCHAR(20) NOT NULL DEFAULT 'active' COMMENT '状态：active/disabled',
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    UNIQUE KEY uk_readers_phone (phone),
    UNIQUE KEY uk_readers_email (email),
    KEY idx_readers_name (name),
    KEY idx_readers_status (status),
    CONSTRAINT chk_readers_status CHECK (status IN ('active', 'disabled'))
) ENGINE = InnoDB COMMENT = '读者';

CREATE TABLE borrow_records (
    id BIGINT UNSIGNED NOT NULL AUTO_INCREMENT,
    book_id BIGINT UNSIGNED NOT NULL COMMENT '图书ID',
    reader_id BIGINT UNSIGNED NOT NULL COMMENT '读者ID',
    borrowed_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP COMMENT '借出时间',
    due_at DATETIME NOT NULL COMMENT '应还时间',
    returned_at DATETIME DEFAULT NULL COMMENT '实际归还时间',
    status VARCHAR(20) NOT NULL DEFAULT 'borrowed' COMMENT '状态：borrowed/returned/overdue',
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    PRIMARY KEY (id),
    KEY idx_borrow_records_book_id (book_id),
    KEY idx_borrow_records_reader_id (reader_id),
    KEY idx_borrow_records_status (status),
    KEY idx_borrow_records_due_at (due_at),
    CONSTRAINT fk_borrow_records_book
        FOREIGN KEY (book_id) REFERENCES books (id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT fk_borrow_records_reader
        FOREIGN KEY (reader_id) REFERENCES readers (id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    CONSTRAINT chk_borrow_records_status CHECK (status IN ('borrowed', 'returned', 'overdue')),
    CONSTRAINT chk_borrow_records_returned_at CHECK (
        (status = 'returned' AND returned_at IS NOT NULL)
        OR (status IN ('borrowed', 'overdue') AND returned_at IS NULL)
    )
) ENGINE = InnoDB COMMENT = '借阅记录';

INSERT INTO books (id, title, author, isbn, category, total_count, available_count, created_at, updated_at) VALUES
(1, 'Java核心技术 卷I', 'Cay S. Horstmann', '9787111636663', '编程', 5, 3, '2026-04-01 09:00:00', '2026-04-20 10:00:00'),
(2, '深入理解Java虚拟机', '周志明', '9787111641247', '编程', 4, 2, '2026-04-01 09:10:00', '2026-04-20 10:05:00'),
(3, '代码整洁之道', 'Robert C. Martin', '9787115216878', '编程', 3, 2, '2026-04-02 09:00:00', '2026-04-20 10:10:00'),
(4, 'MySQL必知必会', 'Ben Forta', '9787115191120', '数据库', 6, 4, '2026-04-02 09:15:00', '2026-04-20 10:15:00'),
(5, '高性能MySQL', 'Silvia Botros', '9787121464744', '数据库', 3, 3, '2026-04-03 09:00:00', '2026-04-20 10:20:00'),
(6, '算法图解', 'Aditya Bhargava', '9787115447630', '算法', 5, 4, '2026-04-03 09:30:00', '2026-04-20 10:25:00'),
(7, '领域驱动设计', 'Eric Evans', '9787302248528', '架构', 2, 1, '2026-04-04 09:00:00', '2026-04-20 10:30:00'),
(8, 'Spring实战', 'Craig Walls', '9787115527929', '编程', 4, 4, '2026-04-04 09:30:00', '2026-04-20 10:35:00');

INSERT INTO readers (id, name, phone, email, status, created_at, updated_at) VALUES
(1, '张三', '13800000001', 'zhangsan@example.com', 'active', '2026-04-05 10:00:00', '2026-04-05 10:00:00'),
(2, '李四', '13800000002', 'lisi@example.com', 'active', '2026-04-05 10:10:00', '2026-04-05 10:10:00'),
(3, '王五', '13800000003', 'wangwu@example.com', 'active', '2026-04-05 10:20:00', '2026-04-05 10:20:00'),
(4, '赵六', '13800000004', 'zhaoliu@example.com', 'disabled', '2026-04-05 10:30:00', '2026-04-12 11:00:00'),
(5, '钱七', '13800000005', 'qianqi@example.com', 'active', '2026-04-05 10:40:00', '2026-04-05 10:40:00');

INSERT INTO borrow_records (id, book_id, reader_id, borrowed_at, due_at, returned_at, status, created_at, updated_at) VALUES
(1, 1, 1, '2026-04-08 14:00:00', '2026-04-22 23:59:59', '2026-04-18 16:20:00', 'returned', '2026-04-08 14:00:00', '2026-04-18 16:20:00'),
(2, 2, 1, '2026-04-12 10:30:00', '2026-04-26 23:59:59', NULL, 'overdue', '2026-04-12 10:30:00', '2026-04-27 00:10:00'),
(3, 4, 2, '2026-04-15 09:15:00', '2026-05-10 23:59:59', NULL, 'borrowed', '2026-04-15 09:15:00', '2026-04-15 09:15:00'),
(4, 6, 3, '2026-04-20 11:00:00', '2026-05-04 23:59:59', NULL, 'borrowed', '2026-04-20 11:00:00', '2026-04-20 11:00:00'),
(5, 7, 5, '2026-04-21 15:45:00', '2026-05-05 23:59:59', NULL, 'borrowed', '2026-04-21 15:45:00', '2026-04-21 15:45:00'),
(6, 3, 2, '2026-04-01 13:30:00', '2026-04-15 23:59:59', '2026-04-14 09:25:00', 'returned', '2026-04-01 13:30:00', '2026-04-14 09:25:00'),
(7, 1, 3, '2026-04-23 10:00:00', '2026-05-07 23:59:59', NULL, 'borrowed', '2026-04-23 10:00:00', '2026-04-23 10:00:00'),
(8, 2, 5, '2026-04-25 16:10:00', '2026-05-09 23:59:59', NULL, 'borrowed', '2026-04-25 16:10:00', '2026-04-25 16:10:00'),
(9, 4, 1, '2026-04-10 10:20:00', '2026-04-24 23:59:59', NULL, 'overdue', '2026-04-10 10:20:00', '2026-04-25 00:10:00');

-- Useful practice queries.
-- Book list with keyword search:
-- SELECT * FROM books
-- WHERE title LIKE CONCAT('%', 'Java', '%')
--    OR author LIKE CONCAT('%', 'Java', '%')
--    OR category LIKE CONCAT('%', 'Java', '%')
-- ORDER BY id DESC
-- LIMIT 10 OFFSET 0;

-- Active borrow records:
-- SELECT br.*, b.title, r.name AS reader_name
-- FROM borrow_records br
-- JOIN books b ON b.id = br.book_id
-- JOIN readers r ON r.id = br.reader_id
-- WHERE br.status IN ('borrowed', 'overdue')
-- ORDER BY br.borrowed_at DESC;

-- Dashboard:
-- SELECT
--     (SELECT COUNT(*) FROM books) AS book_type_count,
--     (SELECT COALESCE(SUM(total_count), 0) FROM books) AS total_book_count,
--     (SELECT COUNT(*) FROM borrow_records WHERE status IN ('borrowed', 'overdue')) AS borrowed_count,
--     (SELECT COUNT(*) FROM borrow_records WHERE status = 'overdue') AS overdue_count,
--     (SELECT COUNT(*) FROM readers WHERE status = 'active') AS active_reader_count;
