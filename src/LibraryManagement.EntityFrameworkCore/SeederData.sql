-- =============================================
-- LIBRARY MANAGEMENT SYSTEM - SAMPLE DATA
-- 40+ Realistic Entries
-- =============================================

USE LibraryDB;
GO

-- =============================================
-- 1. PUBLISHERS (10 entries)
-- =============================================
INSERT INTO publishers (name, email, phone, address) VALUES
('Penguin Random House', 'contact@penguinrandomhouse.com', '+1-212-366-2000', '1745 Broadway, New York, NY 10019, USA'),
('HarperCollins', 'harper@harpercollins.com', '+1-212-207-7000', '195 Broadway, New York, NY 10007, USA'),
('Simon & Schuster', 'info@simonandschuster.com', '+1-212-698-7000', '1230 Avenue of the Americas, New York, NY 10020, USA'),
('Hachette Livre', 'contact@hachette.com', '+33-1-43-92-30-00', '58 Rue Jean Bleuzen, 92170 Vanves, France'),
('Macmillan Publishers', 'contact@macmillan.com', '+1-646-307-5151', '120 Broadway, New York, NY 10271, USA'),
('Oxford University Press', 'academic@oup.com', '+44-1865-556767', 'Great Clarendon Street, Oxford OX2 6DP, UK'),
('Cambridge University Press', 'information@cambridge.org', '+44-1223-358331', 'University Printing House, Cambridge CB2 8BS, UK'),
('Wiley', 'info@wiley.com', '+1-201-748-6000', '111 River Street, Hoboken, NJ 07030, USA'),
('Elsevier', 'info@elsevier.com', '+31-20-485-3757', 'Radarweg 29, 1043 NX Amsterdam, Netherlands'),
('Springer Nature', 'customerservice@springernature.com', '+49-6221-487-0', 'Tiergartenstraße 17, 69121 Heidelberg, Germany');
GO

-- =============================================
-- 2. CATEGORIES (15 entries)
-- =============================================
INSERT INTO categories (name, description) VALUES
('Fiction', 'Imaginative narrative literature including novels and short stories'),
('Science Fiction', 'Futuristic concepts, space exploration, and advanced technology'),
('Fantasy', 'Magic, mythical creatures, and supernatural elements'),
('Mystery & Thriller', 'Suspenseful plots with crime, detection, and psychological tension'),
('Romance', 'Love stories and emotional relationships'),
('Historical Fiction', 'Stories set in past time periods with historical context'),
('Biography & Memoir', 'Life stories and personal accounts of real people'),
('History', 'Factual accounts of past events and civilizations'),
('Science & Technology', 'Scientific principles, discoveries, and technological innovations'),
('Computer Science', 'Programming, algorithms, software development, and IT'),
('Mathematics', 'Mathematical theories, problems, and applications'),
('Philosophy', 'Fundamental questions about existence, knowledge, and ethics'),
('Psychology', 'Study of mind, behavior, and mental processes'),
('Business & Economics', 'Management, finance, marketing, and economic theories'),
('Art & Photography', 'Visual arts, art history, and photography techniques');
GO

-- =============================================
-- 3. ROLES (already inserted, just confirming)
-- =============================================
-- Roles already have: ADMIN, LIBRARIAN, MEMBER

-- =============================================
-- 4. USERS (15 entries - patrons + staff)
-- =============================================
-- Note: Passwords would be hashed in production. Using placeholder format
INSERT INTO users (email, password_hash, first_name, last_name, phone, address, membership_date, is_active, created_at) VALUES
('john.doe@email.com', 'hashed_pwd_1', 'John', 'Doe', '+1-415-555-0101', '123 Main St, San Francisco, CA 94105', '2023-01-15', 1, GETDATE()),
('jane.smith@email.com', 'hashed_pwd_2', 'Jane', 'Smith', '+1-212-555-0202', '456 Park Ave, New York, NY 10022', '2023-02-20', 1, GETDATE()),
('michael.brown@email.com', 'hashed_pwd_3', 'Michael', 'Brown', '+1-310-555-0303', '789 Sunset Blvd, Los Angeles, CA 90028', '2023-03-10', 1, GETDATE()),
('emily.davis@email.com', 'hashed_pwd_4', 'Emily', 'Davis', '+1-312-555-0404', '321 Michigan Ave, Chicago, IL 60601', '2023-04-05', 1, GETDATE()),
('david.wilson@email.com', 'hashed_pwd_5', 'David', 'Wilson', '+1-713-555-0505', '654 Texas St, Houston, TX 77002', '2023-05-12', 0, GETDATE()),  -- Inactive member
('sarah.johnson@email.com', 'hashed_pwd_6', 'Sarah', 'Johnson', '+1-206-555-0606', '987 Pike St, Seattle, WA 98101', '2023-06-18', 1, GETDATE()),
('robert.anderson@email.com', 'hashed_pwd_7', 'Robert', 'Anderson', '+1-617-555-0707', '147 Harvard Sq, Boston, MA 02138', '2023-07-22', 1, GETDATE()),
('lisa.martinez@email.com', 'hashed_pwd_8', 'Lisa', 'Martinez', '+1-305-555-0808', '258 Ocean Dr, Miami, FL 33139', '2023-08-30', 1, GETDATE()),
('james.taylor@email.com', 'hashed_pwd_9', 'James', 'Taylor', '+1-503-555-0909', '369 Broadway, Portland, OR 97201', '2023-09-14', 1, GETDATE()),
('maria.garcia@email.com', 'hashed_pwd_10', 'Maria', 'Garcia', '+1-505-555-1010', '741 Central Ave, Albuquerque, NM 87104', '2023-10-01', 1, GETDATE()),
('admin@library.com', 'hashed_pwd_admin', 'System', 'Administrator', '+1-555-555-5555', 'Library HQ, Main Street, Anytown, USA', '2023-01-01', 1, GETDATE()),
('librarian@library.com', 'hashed_pwd_lib', 'Library', 'Staff', '+1-555-555-5556', 'Library HQ, Main Street, Anytown, USA', '2023-01-01', 1, GETDATE()),
('thomas.edison@email.com', 'hashed_pwd_11', 'Thomas', 'Edison', '+1-973-555-1111', '123 Innovation Way, West Orange, NJ 07052', '2024-01-10', 1, GETDATE()),
('marie.curie@email.com', 'hashed_pwd_12', 'Marie', 'Curie', '+33-1-55-55-1212', '5 Rue de la Sorbonne, Paris 75005, France', '2024-01-15', 1, GETDATE()),
('alan.turing@email.com', 'hashed_pwd_13', 'Alan', 'Turing', '+44-161-555-1313', '1 Kingsley Rd, Manchester M13 9PL, UK', '2024-02-01', 1, GETDATE());
GO

-- =============================================
-- 5. USER_ROLES (assign roles to users)
-- =============================================
-- Admin role (ID 1) - User ID 11
INSERT INTO user_roles (user_id, role_id) VALUES (11, 1);  -- admin@library.com
INSERT INTO user_roles (user_id, role_id) VALUES (12, 2);  -- librarian@library.com
INSERT INTO user_roles (user_id, role_id) VALUES (12, 3);  -- librarian also member

-- Regular members get MEMBER role (ID 3)
INSERT INTO user_roles (user_id, role_id) VALUES 
(1, 3), (2, 3), (3, 3), (4, 3), (5, 3), (6, 3), (7, 3), (8, 3), (9, 3), (10, 3),
(13, 3), (14, 3), (15, 3);
GO

-- =============================================
-- 6. BOOKS (25 entries - main collection)
-- =============================================
INSERT INTO books (isbn, title, author, publication_year, publisher_id, total_copies, available_copies, location_shelf, cover_image_url, description, created_at) VALUES
('978-0451524935', '1984', 'George Orwell', 1949, 1, 5, 3, 'FIC-A-01', 'https://covers.openlibrary.org/b/isbn/9780451524935-L.jpg', 'A dystopian social science fiction novel warning against totalitarianism.', GETDATE()),
('978-0061120084', 'To Kill a Mockingbird', 'Harper Lee', 1960, 2, 4, 2, 'FIC-A-02', 'https://covers.openlibrary.org/b/isbn/9780061120084-L.jpg', 'Classic novel of racism and innocence in the American South.', GETDATE()),
('978-0141439518', 'Pride and Prejudice', 'Jane Austen', 1813, 1, 6, 5, 'ROM-A-01', 'https://covers.openlibrary.org/b/isbn/9780141439518-L.jpg', 'Romantic novel of manners set in Georgian England.', GETDATE()),
('978-0547928227', 'The Hobbit', 'J.R.R. Tolkien', 1937, 3, 8, 4, 'FAN-A-01', 'https://covers.openlibrary.org/b/isbn/9780547928227-L.jpg', 'Fantasy adventure following Bilbo Baggins.', GETDATE()),
('978-0553386790', 'A Game of Thrones', 'George R.R. Martin', 1996, 4, 5, 2, 'FAN-B-01', 'https://covers.openlibrary.org/b/isbn/9780553386790-L.jpg', 'First book in A Song of Ice and Fire series.', GETDATE()),
('978-0441172719', 'Dune', 'Frank Herbert', 1965, 5, 4, 1, 'SF-A-01', 'https://covers.openlibrary.org/b/isbn/9780441172719-L.jpg', 'Epic science fiction set on desert planet Arrakis.', GETDATE()),
('978-0345391803', 'The Hitchhiker''s Guide to the Galaxy', 'Douglas Adams', 1979, 6, 7, 4, 'SF-A-02', 'https://covers.openlibrary.org/b/isbn/9780345391803-L.jpg', 'Comic science fiction comedy series.', GETDATE()),
('978-0743273565', 'The Great Gatsby', 'F. Scott Fitzgerald', 1925, 3, 4, 1, 'FIC-B-01', 'https://covers.openlibrary.org/b/isbn/9780743273565-L.jpg', 'Tragic story of Jay Gatsby in the Jazz Age.', GETDATE()),
('978-0316769488', 'The Catcher in the Rye', 'J.D. Salinger', 1951, 2, 4, 3, 'FIC-B-02', 'https://covers.openlibrary.org/b/isbn/9780316769488-L.jpg', 'Story of teenage alienation and angst.', GETDATE()),
('978-0060850524', 'Brave New World', 'Aldous Huxley', 1932, 2, 3, 2, 'SF-B-01', 'https://covers.openlibrary.org/b/isbn/9780060850524-L.jpg', 'Dystopian novel about a technologically advanced future.', GETDATE()),
('978-1579550080', 'The Road to Reality', 'Roger Penrose', 2004, 7, 2, 2, 'SCI-A-01', 'https://covers.openlibrary.org/b/isbn/9781579550080-L.jpg', 'Guide to the laws of the universe.', GETDATE()),
('978-0131103627', 'The C Programming Language', 'Brian Kernighan, Dennis Ritchie', 1988, 8, 10, 6, 'CS-A-01', 'https://covers.openlibrary.org/b/isbn/9780131103627-L.jpg', 'The definitive guide to C programming.', GETDATE()),
('978-1491946008', 'Designing Data-Intensive Applications', 'Martin Kleppmann', 2017, 9, 4, 3, 'CS-B-01', 'https://covers.openlibrary.org/b/isbn/9781491946008-L.jpg', 'Reliable, scalable, and maintainable systems.', GETDATE()),
('978-0132350884', 'Clean Code', 'Robert C. Martin', 2008, 1, 6, 2, 'CS-A-02', 'https://covers.openlibrary.org/b/isbn/9780132350884-L.jpg', 'Handbook of agile software craftsmanship.', GETDATE()),
('978-1617294549', 'Spring in Action', 'Craig Walls', 2018, 10, 5, 4, 'CS-B-02', 'https://covers.openlibrary.org/b/isbn/9781617294549-L.jpg', 'Comprehensive guide to Spring Framework.', GETDATE()),
('978-1118063330', 'Steve Jobs', 'Walter Isaacson', 2011, 8, 3, 1, 'BIO-A-01', 'https://covers.openlibrary.org/b/isbn/9781118063330-L.jpg', 'Biography of Apple co-founder.', GETDATE()),
('978-0374275631', 'The Innovators', 'Walter Isaacson', 2014, 3, 3, 3, 'HIS-A-01', 'https://covers.openlibrary.org/b/isbn/9780374275631-L.jpg', 'History of the digital revolution.', GETDATE()),
('978-0465050659', 'The Elegant Universe', 'Brian Greene', 1999, 5, 2, 1, 'SCI-A-02', 'https://covers.openlibrary.org/b/isbn/9780465050659-L.jpg', 'Superstrings, hidden dimensions, and the quest for the ultimate theory.', GETDATE()),
('978-0192807234', 'A Short History of Nearly Everything', 'Bill Bryson', 2003, 6, 4, 2, 'SCI-B-01', 'https://covers.openlibrary.org/b/isbn/9780192807234-L.jpg', 'Accessible journey through scientific discoveries.', GETDATE()),
('978-0142000283', 'Guns, Germs, and Steel', 'Jared Diamond', 1997, 1, 4, 3, 'HIS-B-01', 'https://covers.openlibrary.org/b/isbn/9780142000283-L.jpg', 'Fates of human societies.', GETDATE()),
('978-0679783268', 'The Power of Habit', 'Charles Duhigg', 2012, 3, 5, 4, 'PSY-A-01', 'https://covers.openlibrary.org/b/isbn/9780679783268-L.jpg', 'Why we do what we do in life and business.', GETDATE()),
('978-1594204852', 'Sapiens: A Brief History of Humankind', 'Yuval Noah Harari', 2011, 2, 7, 5, 'HIS-A-02', 'https://covers.openlibrary.org/b/isbn/9781594204852-L.jpg', 'From the Stone Age to the 21st century.', GETDATE()),
('978-0062315007', 'The Martian', 'Andy Weir', 2011, 2, 6, 4, 'SF-B-02', 'https://covers.openlibrary.org/b/isbn/9780062315007-L.jpg', 'Astronaut stranded on Mars survival story.', GETDATE()),
('978-0385537858', 'Project Hail Mary', 'Andy Weir', 2021, 4, 5, 5, 'SF-B-03', 'https://covers.openlibrary.org/b/isbn/9780385537858-L.jpg', 'Lone astronaut on a desperate mission.', GETDATE()),
('978-0316272789', 'The Song of Achilles', 'Madeline Miller', 2011, 4, 4, 3, 'ROM-B-01', 'https://covers.openlibrary.org/b/isbn/9780316272789-L.jpg', 'Retelling of the Iliad focusing on Achilles and Patroclus.', GETDATE());
GO

-- =============================================
-- 7. BOOK_CATEGORIES (assign multiple categories to books)
-- =============================================
INSERT INTO book_categories (book_id, category_id) VALUES
(1, 1), (1, 4),  -- 1984: Fiction, Mystery
(2, 1), (2, 6),  -- To Kill a Mockingbird: Fiction, Historical Fiction
(3, 1), (3, 5),  -- Pride and Prejudice: Fiction, Romance
(4, 3), (4, 4),  -- Hobbit: Fantasy, Mystery
(5, 3), (5, 4),  -- Game of Thrones: Fantasy, Mystery
(6, 2), (6, 4),  -- Dune: Sci-Fi, Mystery
(7, 2), (7, 9),  -- Hitchhiker: Sci-Fi, Science
(8, 1),          -- Gatsby: Fiction
(9, 1), (9, 12), -- Catcher: Fiction, Philosophy
(10, 2), (10, 9),-- Brave New World: Sci-Fi, Science
(11, 9), (11, 10),-- Road to Reality: Science, Computer Science
(12, 10), (12, 11),-- C Programming: CS, Math
(13, 10),        -- Designing Data-Intensive Apps: CS
(14, 10),        -- Clean Code: CS
(15, 10),        -- Spring in Action: CS
(16, 7),         -- Steve Jobs: Biography
(17, 7), (17, 8),-- Innovators: Biography, History
(18, 9),         -- Elegant Universe: Science
(19, 8), (19, 9),-- Short History: History, Science
(20, 6), (20, 8),-- Guns, Germs, Steel: Historical Fiction, History
(21, 13),        -- Power of Habit: Psychology
(22, 6), (22, 8),-- Sapiens: Historical Fiction, History
(23, 2),         -- Martian: Sci-Fi
(24, 2),         -- Project Hail Mary: Sci-Fi
(25, 1), (25, 5);-- Song of Achilles: Fiction, Romance
GO

-- =============================================
-- 8. BORROW_RECORDS (20+ entries - active and historical)
-- =============================================
INSERT INTO borrow_records (user_id, book_id, borrow_date, due_date, return_date, status, created_at) VALUES
-- Active borrows (not yet returned)
(1, 1, '2025-01-10', '2025-01-24', NULL, 'BORROWED', '2025-01-10 09:15:00'),
(2, 4, '2025-01-12', '2025-01-26', NULL, 'BORROWED', '2025-01-12 14:30:00'),
(3, 6, '2025-01-08', '2025-01-22', NULL, 'BORROWED', '2025-01-08 11:00:00'),
(4, 12, '2025-01-05', '2025-01-19', NULL, 'BORROWED', '2025-01-05 10:20:00'),
(6, 14, '2025-01-09', '2025-01-23', NULL, 'BORROWED', '2025-01-09 13:45:00'),
(7, 16, '2025-01-11', '2025-01-25', NULL, 'BORROWED', '2025-01-11 09:30:00'),
(8, 20, '2025-01-07', '2025-01-21', NULL, 'BORROWED', '2025-01-07 15:20:00'),
(9, 22, '2025-01-13', '2025-01-27', NULL, 'BORROWED', '2025-01-13 11:10:00'),
(10, 24, '2025-01-06', '2025-01-20', NULL, 'BORROWED', '2025-01-06 09:45:00'),
(13, 5, '2025-01-01', '2025-01-15', NULL, 'OVERDUE', '2025-01-01 10:00:00'),  -- Overdue
(14, 8, '2024-12-28', '2025-01-11', NULL, 'OVERDUE', '2024-12-28 14:15:00'), -- Overdue

-- Returned borrows (historical)
(1, 3, '2024-12-01', '2024-12-15', '2024-12-14', 'RETURNED', '2024-12-01 09:00:00'),
(2, 7, '2024-11-15', '2024-11-29', '2024-11-28', 'RETURNED', '2024-11-15 11:30:00'),
(3, 10, '2024-12-10', '2024-12-24', '2024-12-22', 'RETURNED', '2024-12-10 13:20:00'),
(4, 13, '2024-11-20', '2024-12-04', '2024-12-03', 'RETURNED', '2024-11-20 10:15:00'),
(5, 17, '2024-10-05', '2024-10-19', '2024-10-18', 'RETURNED', '2024-10-05 09:45:00'),
(6, 19, '2024-11-25', '2024-12-09', '2024-12-07', 'RETURNED', '2024-11-25 14:00:00'),
(7, 21, '2024-12-05', '2024-12-19', '2024-12-18', 'RETURNED', '2024-12-05 11:20:00'),
(8, 2, '2024-11-10', '2024-11-24', '2024-11-22', 'RETURNED', '2024-11-10 09:30:00'),
(9, 9, '2024-12-15', '2024-12-29', '2024-12-27', 'RETURNED', '2024-12-15 10:45:00'),
(10, 15, '2024-11-30', '2024-12-14', '2024-12-13', 'RETURNED', '2024-11-30 13:30:00'),
(13, 18, '2024-12-20', '2025-01-03', '2025-01-02', 'RETURNED', '2024-12-20 15:00:00'),
(14, 11, '2024-12-18', '2025-01-01', '2025-01-01', 'RETURNED', '2024-12-18 12:00:00'),
(15, 23, '2024-12-22', '2025-01-05', '2025-01-04', 'RETURNED', '2024-12-22 09:00:00');
GO

-- =============================================
-- 9. FINES (associated with overdue books)
-- =============================================
-- Fines for overdue books (assuming $0.50 per day)
INSERT INTO fines (borrow_record_id, user_id, amount, days_overdue, paid, paid_date, created_at) VALUES
-- Fine for borrow_record_id 21 (overdue by 5 days as of today)
(21, 13, 2.50, 5, 0, NULL, GETDATE()),
-- Fine for borrow_record_id 22 (overdue by 12 days as of today)  
(22, 14, 6.00, 12, 0, NULL, GETDATE());

-- Some paid fines from historical overdue books
-- We'll add more fines for historical records that were returned late
INSERT INTO fines (borrow_record_id, user_id, amount, days_overdue, paid, paid_date, created_at) VALUES
-- Historical fines (paid)
(33, 8, 3.50, 7, 1, '2024-11-29', '2024-11-22'),
(34, 9, 2.00, 4, 1, '2025-01-05', '2024-12-29'),
(35, 10, 1.50, 3, 1, '2024-12-17', '2024-12-14');
GO

-- =============================================
-- 10. ADDITIONAL BOOKS (more entries to reach 30+ books)
-- =============================================
INSERT INTO books (isbn, title, author, publication_year, publisher_id, total_copies, available_copies, location_shelf, cover_image_url, description, created_at) VALUES
('978-0307476463', 'The Girl with the Dragon Tattoo', 'Stieg Larsson', 2005, 5, 5, 4, 'MYS-A-01', NULL, 'Psychological thriller about a missing heiress.', GETDATE()),
('978-0307474278', 'Gone Girl', 'Gillian Flynn', 2012, 3, 4, 2, 'MYS-A-02', NULL, 'Suspense thriller about a disappearing wife.', GETDATE()),
('978-0385514231', 'Angels & Demons', 'Dan Brown', 2000, 4, 6, 5, 'MYS-B-01', NULL, 'Robert Langdon mystery thriller.', GETDATE()),
('978-0143111595', 'The Kite Runner', 'Khaled Hosseini', 2003, 1, 5, 3, 'FIC-C-01', NULL, 'Story of friendship and redemption in Afghanistan.', GETDATE()),
('978-0735211292', 'Where the Crawdads Sing', 'Delia Owens', 2018, 1, 7, 6, 'FIC-C-02', NULL, 'Mystery and romance in North Carolina marshes.', GETDATE());
GO

-- Assign categories to new books
INSERT INTO book_categories (book_id, category_id) VALUES
(26, 4), (26, 1),   -- Dragon Tattoo: Mystery, Fiction
(27, 4), (27, 13),  -- Gone Girl: Mystery, Psychology
(28, 4), (28, 1),   -- Angels & Demons: Mystery, Fiction
(29, 1), (29, 6),   -- Kite Runner: Fiction, Historical Fiction
(30, 1), (30, 5);   -- Crawdads: Fiction, Romance
GO

-- More borrow records for new books
INSERT INTO borrow_records (user_id, book_id, borrow_date, due_date, return_date, status, created_at) VALUES
(2, 26, '2025-01-14', '2025-01-28', NULL, 'BORROWED', GETDATE()),
(3, 28, '2025-01-12', '2025-01-26', NULL, 'BORROWED', GETDATE()),
(4, 30, '2025-01-09', '2025-01-23', '2025-01-21', 'RETURNED', GETDATE());
GO

-- =============================================
-- VERIFICATION QUERIES
-- =============================================
-- Check counts
SELECT 'Total Books' as Item, COUNT(*) as Count FROM books
UNION ALL
SELECT 'Total Users', COUNT(*) FROM users
UNION ALL
SELECT 'Total Borrow Records', COUNT(*) FROM borrow_records
UNION ALL
SELECT 'Active Borrows', COUNT(*) FROM borrow_records WHERE status = 'BORROWED'
UNION ALL
SELECT 'Overdue Books', COUNT(*) FROM borrow_records WHERE status = 'OVERDUE'
UNION ALL
SELECT 'Total Fines', COUNT(*) FROM fines
UNION ALL
SELECT 'Unpaid Fines', COUNT(*) FROM fines WHERE paid = 0;
GO

-- Show active borrows with user and book info
SELECT 
    u.first_name + ' ' + u.last_name AS User,
    b.title AS Book,
    br.borrow_date,
    br.due_date,
    DATEDIFF(day, GETDATE(), br.due_date) AS DaysLeft,
    br.status
FROM borrow_records br
INNER JOIN users u ON br.user_id = u.id
INNER JOIN books b ON br.book_id = b.id
WHERE br.status IN ('BORROWED', 'OVERDUE')
ORDER BY br.due_date;
GO

-- Show library statistics
SELECT 
    (SELECT COUNT(*) FROM books) AS TotalBooks,
    (SELECT SUM(total_copies) FROM books) AS TotalPhysicalCopies,
    (SELECT COUNT(*) FROM borrow_records WHERE status = 'BORROWED') AS CurrentlyBorrowed,
    (SELECT COUNT(*) FROM fines WHERE paid = 0) AS OutstandingFines,
    (SELECT ISNULL(SUM(amount), 0) FROM fines WHERE paid = 0) AS TotalFineAmount;
GO
