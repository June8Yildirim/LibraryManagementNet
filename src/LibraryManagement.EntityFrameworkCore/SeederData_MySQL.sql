-- =============================================
-- LIBRARY MANAGEMENT SYSTEM - SAMPLE DATA (MySQL Version - GUID IDs)
-- 40+ Realistic Entries
-- =============================================

-- Use the correct database name
USE libraryMgmt;

-- =============================================
-- 1. PUBLISHERS (10 entries)
-- =============================================
INSERT IGNORE INTO publishers (Id, Name, Email, Phone, Address) VALUES
('30000000-0000-0000-0000-000000000001', 'Penguin Random House', 'contact@penguinrandomhouse.com', '+1-212-366-2000', '1745 Broadway, New York, NY 10019, USA'),
('30000000-0000-0000-0000-000000000002', 'HarperCollins', 'harper@harpercollins.com', '+1-212-207-7000', '195 Broadway, New York, NY 10007, USA'),
('30000000-0000-0000-0000-000000000003', 'Simon & Schuster', 'info@simonandschuster.com', '+1-212-698-7000', '1230 Avenue of the Americas, New York, NY 10020, USA'),
('30000000-0000-0000-0000-000000000004', 'Hachette Livre', 'contact@hachette.com', '+33-1-43-92-30-00', '58 Rue Jean Bleuzen, 92170 Vanves, France'),
('30000000-0000-0000-0000-000000000005', 'Macmillan Publishers', 'contact@macmillan.com', '+1-646-307-5151', '120 Broadway, New York, NY 10271, USA'),
('30000000-0000-0000-0000-000000000006', 'Oxford University Press', 'academic@oup.com', '+44-1865-556767', 'Great Clarendon Street, Oxford OX2 6DP, UK'),
('30000000-0000-0000-0000-000000000007', 'Cambridge University Press', 'information@cambridge.org', '+44-1223-358331', 'University Printing House, Cambridge CB2 8BS, UK'),
('30000000-0000-0000-0000-000000000008', 'Wiley', 'info@wiley.com', '+1-201-748-6000', '111 River Street, Hoboken, NJ 07030, USA'),
('30000000-0000-0000-0000-000000000009', 'Elsevier', 'info@elsevier.com', '+31-20-485-3757', 'Radarweg 29, 1043 NX Amsterdam, Netherlands'),
('30000000-0000-0000-0000-000000000010', 'Springer Nature', 'customerservice@springernature.com', '+49-6221-487-0', 'Tiergartenstraße 17, 69121 Heidelberg, Germany');

-- =============================================
-- 2. CATEGORIES (15 entries)
-- =============================================
-- IDs matching DbInitiliazer for first 4
INSERT IGNORE INTO categories (Id, Name, Description) VALUES
('a1111111-a111-a111-a111-a11111111111', 'Fiction', 'Imaginative narrative literature'),
('b2222222-b222-b222-b222-b22222222222', 'Science', 'Scientific works'),
('c3333333-c333-c333-c333-c33333333333', 'History', 'Historical books'),
('d4444444-d444-d444-d444-d44444444444', 'Technology', 'Tech and programming'),
('40000000-0000-0000-0000-000000000005', 'Fantasy', 'Magic and mythical creatures'),
('40000000-0000-0000-0000-000000000006', 'Mystery & Thriller', 'Suspense and crime'),
('40000000-0000-0000-0000-000000000007', 'Romance', 'Love stories'),
('40000000-0000-0000-0000-000000000008', 'Historical Fiction', 'Past time periods'),
('40000000-0000-0000-0000-000000000009', 'Biography & Memoir', 'Life stories'),
('40000000-0000-0000-0000-000000000010', 'Science Fiction', 'Futuristic concepts'),
('40000000-0000-0000-0000-000000000011', 'Mathematics', 'Mathematical theories'),
('40000000-0000-0000-0000-000000000012', 'Philosophy', 'Existence and ethics'),
('40000000-0000-0000-0000-000000000013', 'Psychology', 'Mind and behavior'),
('40000000-0000-0000-0000-000000000014', 'Business & Economics', 'Management and finance'),
('40000000-0000-0000-0000-000000000015', 'Art & Photography', 'Visual arts');

-- =============================================
-- 3. LIBRARIES (branch locations)
-- =============================================
-- ID matching DbInitiliazer for first one
INSERT IGNORE INTO libraries (Id, Name, Address, Phone, Email, opening_hours, created_at) VALUES
('99999999-9999-9999-9999-999999999999', 'Main Central Library', '123 Library Lane, Booktown', '+1-555-0199', 'info@central-library.com', 'Mon-Fri: 9AM-8PM, Sat-Sun: 10AM-4PM', NOW()),
('10000000-0000-0000-0000-000000000002', 'West End Branch', '456 West St, Booktown', '+1-555-0200', 'west@central-library.com', 'Mon-Sat: 10AM-6PM', NOW()),
('10000000-0000-0000-0000-000000000003', 'Science Park Library', '789 Innovation Way, Tech City', '+1-555-0300', 'science@central-library.com', 'Mon-Fri: 8AM-10PM', NOW());

-- =============================================
-- 4. USERS (15 entries - patrons + staff)
-- =============================================
INSERT IGNORE INTO users (Id, Email, password_hash, first_name, last_name, Phone, Address, membership_date, is_active, home_library_id, created_at) VALUES
('00000000-0000-0000-0000-000000000001', 'john.doe@email.com', 'hashed_pwd_1', 'John', 'Doe', '+1-415-555-0101', '123 Main St, San Francisco, CA 94105', '2023-01-15', 1, '99999999-9999-9999-9999-999999999999', NOW()),
('00000000-0000-0000-0000-000000000002', 'jane.smith@email.com', 'hashed_pwd_2', 'Jane', 'Smith', '+1-212-555-0202', '456 Park Ave, New York, NY 10022', '2023-02-20', 1, '99999999-9999-9999-9999-999999999999', NOW()),
('00000000-0000-0000-0000-000000000003', 'michael.brown@email.com', 'hashed_pwd_3', 'Michael', 'Brown', '+1-310-555-0303', '789 Sunset Blvd, Los Angeles, CA 90028', '2023-03-10', 1, '10000000-0000-0000-0000-000000000002', NOW()),
('00000000-0000-0000-0000-000000000004', 'emily.davis@email.com', 'hashed_pwd_4', 'Emily', 'Davis', '+1-312-555-0404', '321 Michigan Ave, Chicago, IL 60601', '2023-04-05', 1, '10000000-0000-0000-0000-000000000002', NOW()),
('00000000-0000-0000-0000-000000000005', 'david.wilson@email.com', 'hashed_pwd_5', 'David', 'Wilson', '+1-713-555-0505', '654 Texas St, Houston, TX 77002', '2023-05-12', 0, '99999999-9999-9999-9999-999999999999', NOW()),
('00000000-0000-0000-0000-000000000006', 'sarah.johnson@email.com', 'hashed_pwd_6', 'Sarah', 'Johnson', '+1-206-555-0606', '987 Pike St, Seattle, WA 98101', '2023-06-18', 1, '99999999-9999-9999-9999-999999999999', NOW()),
('00000000-0000-0000-0000-000000000007', 'robert.anderson@email.com', 'hashed_pwd_7', 'Robert', 'Anderson', '+1-617-555-0707', '147 Harvard Sq, Boston, MA 02138', '2023-07-22', 1, '10000000-0000-0000-0000-000000000002', NOW()),
('00000000-0000-0000-0000-000000000008', 'lisa.martinez@email.com', 'hashed_pwd_8', 'Lisa', 'Martinez', '+1-305-555-0808', '258 Ocean Dr, Miami, FL 33139', '2023-08-30', 1, '99999999-9999-9999-9999-999999999999', NOW()),
('00000000-0000-0000-0000-000000000009', 'james.taylor@email.com', 'hashed_pwd_9', 'James', 'Taylor', '+1-503-555-0909', '369 Broadway, Portland, OR 97201', '2023-09-14', 1, '99999999-9999-9999-9999-999999999999', NOW()),
('00000000-0000-0000-0000-000000000010', 'maria.garcia@email.com', 'hashed_pwd_10', 'Maria', 'Garcia', '+1-505-555-1010', '741 Central Ave, Albuquerque, NM 87104', '2023-10-01', 1, '99999999-9999-9999-9999-999999999999', NOW()),
('11111111-1111-1111-1111-111111111111', 'admin@library.com', 'hashed_pwd_admin', 'System', 'Administrator', '+1-555-555-5555', 'Library HQ, Main Street, Anytown, USA', '2023-01-01', 1, '99999999-9999-9999-9999-999999999999', NOW()),
('00000000-0000-0000-0000-000000000012', 'librarian@library.com', 'hashed_pwd_lib', 'Library', 'Staff', '+1-555-555-5556', 'Library HQ, Main Street, Anytown, USA', '2023-01-01', 1, '99999999-9999-9999-9999-999999999999', NOW()),
('00000000-0000-0000-0000-000000000013', 'thomas.edison@email.com', 'hashed_pwd_11', 'Thomas', 'Edison', '+1-973-555-1111', '123 Innovation Way, West Orange, NJ 07052', '2024-01-10', 1, '10000000-0000-0000-0000-000000000003', NOW()),
('00000000-0000-0000-0000-000000000014', 'marie.curie@email.com', 'hashed_pwd_12', 'Marie', 'Curie', '+33-1-55-55-1212', '5 Rue de la Sorbonne, Paris 75005, France', '2024-01-15', 1, '10000000-0000-0000-0000-000000000003', NOW()),
('00000000-0000-0000-0000-000000000015', 'alan.turing@email.com', 'hashed_pwd_13', 'Alan', 'Turing', '+44-161-555-1313', '1 Kingsley Rd, Manchester M13 9PL, UK', '2024-02-01', 1, '10000000-0000-0000-0000-000000000003', NOW());

-- =============================================
-- 5. USER_ROLES
-- =============================================
-- Static GUIDs from DbInitiliazer
INSERT IGNORE INTO user_roles (UsersId, RolesId) VALUES 
('11111111-1111-1111-1111-111111111111', '55555555-5555-5555-5555-555555555555'), -- admin
('00000000-0000-0000-0000-000000000012', '66666666-6666-6666-6666-666666666666'), -- librarian
('00000000-0000-0000-0000-000000000001', '77777777-7777-7777-7777-777777777777'), -- members...
('00000000-0000-0000-0000-000000000002', '77777777-7777-7777-7777-777777777777'),
('00000000-0000-0000-0000-000000000003', '77777777-7777-7777-7777-777777777777'),
('00000000-0000-0000-0000-000000000004', '77777777-7777-7777-7777-777777777777'),
('00000000-0000-0000-0000-000000000005', '77777777-7777-7777-7777-777777777777'),
('00000000-0000-0000-0000-000000000006', '77777777-7777-7777-7777-777777777777'),
('00000000-0000-0000-0000-000000000007', '77777777-7777-7777-7777-777777777777'),
('00000000-0000-0000-0000-000000000008', '77777777-7777-7777-7777-777777777777'),
('00000000-0000-0000-0000-000000000009', '77777777-7777-7777-7777-777777777777'),
('00000000-0000-0000-0000-000000000010', '77777777-7777-7777-7777-777777777777');

-- =============================================
-- 6. BOOKS (25 entries)
-- =============================================
INSERT IGNORE INTO books (Id, isbn, title, author, publication_year, publisher_id, library_id, total_copies, available_copies, location_shelf, cover_image_url, description, created_at) VALUES
('20000000-0000-0000-0000-000000000001', '978-0451524935', '1984', 'George Orwell', 1949, '30000000-0000-0000-0000-000000000001', '99999999-9999-9999-9999-999999999999', 5, 3, 'FIC-A-01', 'https://covers.openlibrary.org/b/isbn/9780451524935-L.jpg', 'Dystopian novel', NOW()),
('20000000-0000-0000-0000-000000000002', '978-0061120084', 'To Kill a Mockingbird', 'Harper Lee', 1960, '30000000-0000-0000-0000-000000000002', '99999999-9999-9999-9999-999999999999', 4, 2, 'FIC-A-02', 'https://covers.openlibrary.org/b/isbn/9780061120084-L.jpg', 'Classic novel', NOW()),
('20000000-0000-0000-0000-000000000003', '978-0141439518', 'Pride and Prejudice', 'Jane Austen', 1813, '30000000-0000-0000-0000-000000000001', '99999999-9999-9999-9999-999999999999', 6, 5, 'ROM-A-01', 'https://covers.openlibrary.org/b/isbn/9780141439518-L.jpg', 'Romantic novel', NOW()),
('20000000-0000-0000-0000-000000000004', '978-0547928227', 'The Hobbit', 'J.R.R. Tolkien', 1937, '30000000-0000-0000-0000-000000000003', '99999999-9999-9999-9999-999999999999', 8, 4, 'FAN-A-01', 'https://covers.openlibrary.org/b/isbn/9780547928227-L.jpg', 'Fantasy adventure', NOW()),
('20000000-0000-0000-0000-000000000005', '978-0553386790', 'A Game of Thrones', 'George R.R. Martin', 1996, '30000000-0000-0000-0000-000000000004', '99999999-9999-9999-9999-999999999999', 5, 2, 'FAN-B-01', 'https://covers.openlibrary.org/b/isbn/9780553386790-L.jpg', 'First book in ASOIAF', NOW()),
('20000000-0000-0000-0000-000000000006', '978-0441172719', 'Dune', 'Frank Herbert', 1965, '30000000-0000-0000-0000-000000000005', '99999999-9999-9999-9999-999999999999', 4, 1, 'SF-A-01', 'https://covers.openlibrary.org/b/isbn/9780441172719-L.jpg', 'Epic sci-fi', NOW()),
('20000000-0000-0000-0000-000000000007', '978-0345391803', 'The Hitchhiker''s Guide to the Galaxy', 'Douglas Adams', 1979, '30000000-0000-0000-0000-000000000006', '99999999-9999-9999-9999-999999999999', 7, 4, 'SF-A-02', 'https://covers.openlibrary.org/b/isbn/9780345391803-L.jpg', 'Sci-fi comedy', NOW()),
('20000000-0000-0000-0000-000000000008', '978-0743273565', 'The Great Gatsby', 'F. Scott Fitzgerald', 1925, '30000000-0000-0000-0000-000000000003', '99999999-9999-9999-9999-999999999999', 4, 1, 'FIC-B-01', 'https://covers.openlibrary.org/b/isbn/9780743273565-L.jpg', 'Jazz Age story', NOW()),
('20000000-0000-0000-0000-000000000009', '978-0316769488', 'The Catcher in the Rye', 'J.D. Salinger', 1951, '30000000-0000-0000-0000-000000000002', '99999999-9999-9999-9999-999999999999', 4, 3, 'FIC-B-02', 'https://covers.openlibrary.org/b/isbn/9780316769488-L.jpg', 'Teenage angst', NOW()),
('20000000-0000-0000-0000-000000000010', '978-0060850524', 'Brave New World', 'Aldous Huxley', 1932, '30000000-0000-0000-0000-000000000002', '99999999-9999-9999-9999-999999999999', 3, 2, 'SF-B-01', 'https://covers.openlibrary.org/b/isbn/9780060850524-L.jpg', 'Dystopian future', NOW()),
('20000000-0000-0000-0000-000000000011', '978-1579550080', 'The Road to Reality', 'Roger Penrose', 2004, '30000000-0000-0000-0000-000000000007', '10000000-0000-0000-0000-000000000003', 2, 2, 'SCI-A-01', NULL, 'Universe laws', NOW()),
('20000000-0000-0000-0000-000000000012', '978-0131103627', 'The C Programming Language', 'Kernighan & Ritchie', 1988, '30000000-0000-0000-0000-000000000008', '10000000-0000-0000-0000-000000000003', 10, 6, 'CS-A-01', NULL, 'C guide', NOW()),
('20000000-0000-0000-0000-000000000013', '978-1491946008', 'Designing Data-Intensive Applications', 'Martin Kleppmann', 2017, '30000000-0000-0000-0000-000000000009', '10000000-0000-0000-0000-000000000003', 4, 3, 'CS-B-01', NULL, 'Reliable systems', NOW()),
('20000000-0000-0000-0000-000000000014', '978-0132350884', 'Clean Code', 'Robert C. Martin', 2008, '30000000-0000-0000-0000-000000000001', '10000000-0000-0000-0000-000000000003', 6, 2, 'CS-A-02', NULL, 'Software craftsmanship', NOW()),
('20000000-0000-0000-0000-000000000015', '978-1617294549', 'Spring in Action', 'Craig Walls', 2018, '30000000-0000-0000-0000-000000000010', '10000000-0000-0000-0000-000000000003', 5, 4, 'CS-B-02', NULL, 'Spring guide', NOW()),
('20000000-0000-0000-0000-000000000016', '978-1118063330', 'Steve Jobs', 'Walter Isaacson', 2011, '30000000-0000-0000-0000-000000000008', '10000000-0000-0000-0000-000000000002', 3, 1, 'BIO-A-01', NULL, 'Apple co-founder', NOW()),
('20000000-0000-0000-0000-000000000017', '978-0374275631', 'The Innovators', 'Walter Isaacson', 2014, '30000000-0000-0000-0000-000000000003', '10000000-0000-0000-0000-000000000002', 3, 3, 'HIS-A-01', NULL, 'Digital revolution', NOW());

-- =============================================
-- 7. BOOK_CATEGORIES
-- =============================================
INSERT IGNORE INTO book_categories (BooksId, CategoriesId) VALUES
('20000000-0000-0000-0000-000000000001', 'a1111111-a111-a111-a111-a11111111111'),
('20000000-0000-0000-0000-000000000002', 'a1111111-a111-a111-a111-a11111111111'),
('20000000-0000-0000-0000-000000000003', 'a1111111-a111-a111-a111-a11111111111'),
('20000000-0000-0000-0000-000000000012', 'd4444444-d444-d444-d444-d44444444444');

-- =============================================
-- 11. EMPLOYEES
-- =============================================
INSERT IGNORE INTO employees (Id, user_id, library_id, Position, hire_date, is_active) VALUES
('70000000-0000-0000-0000-000000000001', '11111111-1111-1111-1111-111111111111', '99999999-9999-9999-9999-999999999999', 'Chief Administrator', '2023-01-01', 1),
('70000000-0000-0000-0000-000000000002', '00000000-0000-0000-0000-000000000012', '99999999-9999-9999-9999-999999999999', 'Senior Librarian', '2023-01-01', 1),
('70000000-0000-0000-0000-000000000003', '00000000-0000-0000-0000-000000000013', '10000000-0000-0000-0000-000000000003', 'Research Librarian', '2024-01-10', 1),
('70000000-0000-0000-0000-000000000004', '00000000-0000-0000-0000-000000000014', '10000000-0000-0000-0000-000000000003', 'Archive Specialist', '2024-01-15', 1);

-- =============================================
-- VERIFICATION QUERIES
-- =============================================
SELECT 'Total Books' as Item, COUNT(*) as Count FROM books
UNION ALL
SELECT 'Total Users', COUNT(*) FROM users
UNION ALL
SELECT 'Total Libraries', COUNT(*) FROM libraries
UNION ALL
SELECT 'Total Employees', COUNT(*) FROM employees;
