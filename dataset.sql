USE MASTER
CREATE DATABASE studySync;
DROP DATABASE studySync;
USE studySync;
GO

-- Users Table
CREATE TABLE Users (
    UserID INT IDENTITY(1,1) PRIMARY KEY,
    FullName NVARCHAR(255) NOT NULL,
    Email NVARCHAR(255) UNIQUE NOT NULL,
    UserPassword VARCHAR(255) NOT NULL,
    CreatedAt DATETIME DEFAULT GETDATE() NOT NULL,
    UserName NVARCHAR(255) UNIQUE NOT NULL
);

-- Subjects Table
CREATE TABLE Subjects (
    SubjectID INT IDENTITY(1,1) PRIMARY KEY,
    SubjectName NVARCHAR(255) UNIQUE NOT NULL
);

-- Topics Table
CREATE TABLE Topics (
    TopicID INT IDENTITY(1,1) PRIMARY KEY,
    TopicName NVARCHAR(255) UNIQUE NOT NULL,
    SubjectID INT NOT NULL,
    FOREIGN KEY (SubjectID) REFERENCES Subjects(SubjectID) ON DELETE CASCADE ON UPDATE CASCADE
);

-- Notes Table
CREATE TABLE Notes (
    NoteID INT IDENTITY(1,1) PRIMARY KEY,
    Title NVARCHAR(255) NOT NULL,
    Description NVARCHAR(MAX) NULL,
    FilePath NVARCHAR(255) NOT NULL,
    UploadedBy INT NOT NULL,
    UploadedAt DATETIME DEFAULT GETDATE() NOT NULL,
    TopicID INT NOT NULL,
    FOREIGN KEY (UploadedBy) REFERENCES Users(UserID) ON DELETE CASCADE,
    FOREIGN KEY (TopicID) REFERENCES Topics(TopicID) ON DELETE CASCADE
);

-- Books Table
CREATE TABLE Books (
    BookID INT IDENTITY(1001,1) PRIMARY KEY,
    BookName NVARCHAR(255) NOT NULL,
    Author NVARCHAR(255) NOT NULL,
    ISBN NVARCHAR(20) UNIQUE NOT NULL,
    PublishedYear INT NOT NULL,
    SubjectID INT NOT NULL,
    FOREIGN KEY (SubjectID) REFERENCES Subjects(SubjectID) ON DELETE CASCADE
);

-- Playlist Table
CREATE TABLE Playlist (
    PlaylistID INT IDENTITY(1,1) PRIMARY KEY,
    UserID INT NOT NULL,
    PlaylistName NVARCHAR(255) NOT NULL,
    FOREIGN KEY (UserID) REFERENCES Users(UserID) ON DELETE CASCADE ON UPDATE CASCADE
);

-- PlaylistNotes Table
CREATE TABLE PlaylistNotes (
    PlaylistID INT NOT NULL,
    NoteID INT NOT NULL,
    PRIMARY KEY (PlaylistID, NoteID),
    FOREIGN KEY (PlaylistID) REFERENCES Playlist(PlaylistID) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (NoteID) REFERENCES Notes(NoteID) ON DELETE NO ACTION ON UPDATE NO ACTION
);

-- BookTopic Table
CREATE TABLE BookTopic (
    BookID INT NOT NULL,
    TopicID INT NOT NULL,
    PRIMARY KEY (BookID, TopicID),
    FOREIGN KEY (BookID) REFERENCES Books(BookID) ON DELETE CASCADE ON UPDATE CASCADE,
    FOREIGN KEY (TopicID) REFERENCES Topics(TopicID) ON DELETE NO ACTION ON UPDATE NO ACTION
);

-- Insert Default User for Deletion
INSERT INTO Users (FullName, Email, UserPassword, CreatedAt, UserName)
VALUES ('Deleted User', 'deleted@studysync.com', 'N/A', GETDATE(), 'deleted_user');

-- Insert Data into Subjects
INSERT INTO Subjects (SubjectName) VALUES
    ('Mathematics'), 
    ('Physics'),
    ('Computer Science'),
    ('Finance'),
    ('Botany'),
    ('Accounting');

-- Insert Data into Topics
INSERT INTO Topics (TopicName, SubjectID) VALUES
    ('Algebra', 1),
    ('Calculus', 1),
    ('Quantum Mechanics', 2),
    ('Data Structures', 3),
    ('Accounting Principles', 6);

-- Insert Data into Users
INSERT INTO Users (FullName, Email, UserPassword, CreatedAt, UserName) VALUES
    ('Hashir Kashif', 'hashirkashif17@gmail.com', 'hk17', GETDATE(), 'hashirkashif17_'),
    ('Anakin', 'anakin@studysync.com', 'secure123', GETDATE(), 'anakin.ml'),
    ('Muhammad Abuzar', 'abuzar18@gmail.com', 'abuzar@18', GETDATE(), 'abuzar_m'),
    ('Sarah Ali', 'sarahali@gmail.com', 'mypassword', GETDATE(), 's4rvh'),
    ('Muhammad Ahmed', 'ahmweed7@gmail.com', 'rma7', GETDATE(), 'ahm'),
    ('Iman Ali', 'iman12@gmail.com', 'iman123', GETDATE(), 'iman_ali');

-- Insert Data into Notes
INSERT INTO Notes (Title, Description, FilePath, UploadedBy, UploadedAt, TopicID) VALUES
    ('Intro to Calculus', 'Limits and Continuity', 'file/calc.pdf', 1, GETDATE(), 2),
    ('Quantum Theory', 'Understanding Quantum Mechanics', 'file/quantum.pdf', 2, GETDATE(), 3),
    ('Linked Lists', 'Intro to Linked Lists', 'file/linked_lists.pdf', 4, GETDATE(), 4),
    ('Unemployment', 'Types of Unemployment', 'file/unemployment.pdf', 5, GETDATE(), 5);

-- Insert Data into Books
INSERT INTO Books (BookName, Author, ISBN, PublishedYear, SubjectID) VALUES
    ('Mathematics Essentials', 'John Doe', '978-1-111-11111-1', 2020, 1),
    ('Physics for Beginners', 'Jane Smith', '978-1-222-22222-2', 2019, 2),
    ('Computer Science Handbook', 'Alice Johnson', '978-1-333-33333-3', 2021, 3),
    ('Financial Accounting', 'Robert Brown', '978-1-444-44444-4', 2018, 4),
    ('Introduction to Botany', 'Michael Green', '978-1-555-55555-5', 2022, 5);

-- Insert Data into Playlist
INSERT INTO Playlist (UserID, PlaylistName) VALUES
    (6, 'Math Notes'),
    (2, 'Physics Resources'),
    (4, 'CS Study Guide'),
    (5, 'Finance Materials'),
    (3, 'Botany Research');

-- Insert Data into PlaylistNotes
INSERT INTO PlaylistNotes (PlaylistID, NoteID) VALUES
    (1, 1),
    (2, 3),
    (3, 4),
    (4, 2),
    (5, 4);

-- Insert Data into BookTopic
INSERT INTO BookTopic (BookID, TopicID) VALUES
    (1001, 1),
    (1002, 3),
    (1003, 4),
    (1004, 2),
    (1005, 5);


ALTER TABLE Books
ADD FilePath NVARCHAR(500) NULL; 

UPDATE Books 
SET FilePath = 'C:\Users\HOME\OneDrive\Desktop\book\coal.pdf' 
WHERE BookID = 1001;

UPDATE Books 
SET FilePath = 'C:\Users\HOME\OneDrive\Desktop\book\linearalgebra.pdf' 
WHERE BookID = 1002;

UPDATE Books 
SET FilePath = 'C:\Users\HOME\OneDrive\Desktop\book\database.pdf' 
WHERE BookID = 1003;

UPDATE Books 
SET FilePath = 'C:\Users\HOME\OneDrive\Desktop\book\datastructure.pdf' 
WHERE BookID = 1004;

UPDATE Books 
SET FilePath = 'C:\Users\HOME\OneDrive\Desktop\book\mvc.pdf' 
WHERE BookID = 1005;


SELECT * FROM Books;

-- Update Book Names According to File Paths
UPDATE Books 
SET BookName = 'coal' 
WHERE FilePath = 'C:\Users\HOME\OneDrive\Desktop\coal.pdf';

UPDATE Books 
SET BookName = 'linearalgebra' 
WHERE FilePath = 'C:\Users\HOME\OneDrive\Desktop\linearalgebra.pdf';

UPDATE Books 
SET BookName = 'database' 
WHERE FilePath = 'C:\Users\HOME\OneDrive\Desktop\database.pdf';

UPDATE Books 
SET BookName = 'datastructure' 
WHERE FilePath = 'C:\Users\HOME\OneDrive\Desktop\datastructure.pdf';

UPDATE Books 
SET BookName = 'MVC' 
WHERE FilePath = 'C:\Users\HOME\OneDrive\Desktop\mvc.pdf';

SELECT * FROM Books;



SELECT * FROM Users;
SELECT * FROM Subjects;
SELECT * FROM Topics;
SELECT * FROM Notes;
SELECT * FROM Books;
SELECT * FROM Playlist;
SELECT * FROM PlaylistNotes;
SELECT * FROM BookTopic;