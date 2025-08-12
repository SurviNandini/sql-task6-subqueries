-- Task 6: Subqueries and Nested Queries – Library Management System

-- 1. Scalar subquery: Get the title of the most recently published book
SELECT Title
FROM Book
WHERE PublishedYear = (SELECT MAX(PublishedYear) FROM Book);

-- 2. IN subquery: Members who have borrowed at least one book
SELECT Name
FROM Member
WHERE MemberID IN (SELECT DISTINCT MemberID FROM Issue);

-- 3. NOT IN subquery: Members who have never borrowed a book
SELECT Name
FROM Member
WHERE MemberID NOT IN (SELECT DISTINCT MemberID FROM Issue);

-- 4. Correlated subquery: Members who borrowed more than 1 book
SELECT Name
FROM Member m
WHERE (SELECT COUNT(*) FROM Issue i WHERE i.MemberID = m.MemberID) > 1;

-- 5. EXISTS subquery: Authors with at least one book in the library
SELECT Name
FROM Author a
WHERE EXISTS (SELECT 1 FROM Book b WHERE b.AuthorID = a.AuthorID);

-- 6. NOT EXISTS subquery: Books that were never issued
SELECT Title
FROM Book b
WHERE NOT EXISTS (SELECT 1 FROM Issue i WHERE i.BookID = b.BookID);

-- 7. Subquery in FROM: Average pages per genre
SELECT Genre, AVG_Pages
FROM (
    SELECT Genre, AVG(Pages) AS AVG_Pages
    FROM Book
    GROUP BY Genre
) AS GenreStats;

-- 8. Subquery with comparison: Books with more pages than the average
SELECT Title, Pages
FROM Book
WHERE Pages > (SELECT AVG(Pages) FROM Book);

-- 9. Nested subquery: Members who borrowed books with max pages
SELECT DISTINCT m.Name
FROM Member m
JOIN Issue i ON m.MemberID = i.MemberID
JOIN Book b ON i.BookID = b.BookID
WHERE b.Pages = (SELECT MAX(Pages) FROM Book);

-- 10. Multi-column subquery: Member and book pairs where fine > avg fine
SELECT i.MemberID, i.BookID
FROM Issue i
JOIN Return r ON i.IssueID = r.IssueID
WHERE r.FineAmount > (SELECT AVG(FineAmount) FROM Return);
