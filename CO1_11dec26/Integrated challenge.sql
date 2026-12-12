/*
--------------------------------------------------
Course       : MySQL Practical
Session      : 13A - Extended DDL Assignment
Topic        : Integrated Challenge
Purpose      : Managing the Library Database
Author       : Varsha Suresh
Date         : 12-12-2026
--------------------------------------------------
*/

USE library_db;

#Q19
SHOW TABLES;

DESCRIBE book;

DESCRIBE member;

CREATE INDEX idx_book_title
ON book(title);

SHOW INDEX FROM book;

ALTER TABLE book
ADD COLUMN publisher VARCHAR(80);

ALTER TABLE book
RENAME COLUMN publisher TO publisher_name;

DESCRIBE book;


#Q20
TRUNCATE TABLE book;

SELECT COUNT(*) FROM book;

SHOW TABLE STATUS LIKE 'book';

-- Expected Row Count: 0
-- AUTO_INCREMENT: 1

-- TRUNCATE is preferable to DELETE because
-- it removes all records efficiently and
-- automatically resets AUTO_INCREMENT.
-- It does not remove the table structure.


#Q21
-- ALTER TABLE is better than DROP TABLE because:

-- 1. ALTER TABLE preserves existing records
--    while modifying the table structure.

-- 2. ALTER TABLE avoids unnecessarily removing
--    existing indexes, constraints and relationships.

-- DROP TABLE and recreating a table is acceptable
-- in a testing environment where the existing
-- data is no longer required.