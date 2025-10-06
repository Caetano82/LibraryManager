CREATE TABLE IF NOT EXISTS Users (
  Id CHAR(36) PRIMARY KEY,
  Email VARCHAR(200) NOT NULL UNIQUE,
  PasswordHash VARCHAR(255) NOT NULL,
  Name VARCHAR(120) NOT NULL,
  CreatedAt DATETIME NOT NULL
);

CREATE TABLE IF NOT EXISTS Books (
  Id CHAR(36) PRIMARY KEY,
  Title VARCHAR(200) NOT NULL,
  Author VARCHAR(200) NOT NULL,
  Isbn VARCHAR(40) NOT NULL UNIQUE,
  Description TEXT NULL,
  CoverUrl VARCHAR(500) NULL,
  IsActive TINYINT(1) NOT NULL DEFAULT 1,
  CreatedAt DATETIME NOT NULL
);

CREATE TABLE IF NOT EXISTS Rentals (
  Id CHAR(36) PRIMARY KEY,
  BookId CHAR(36) NOT NULL,
  UserId CHAR(36) NOT NULL,
  RentedAt DATETIME NOT NULL,
  ReturnedAt DATETIME NULL,
  CONSTRAINT FK_Rentals_Books FOREIGN KEY (BookId) REFERENCES Books(Id),
  CONSTRAINT FK_Rentals_Users FOREIGN KEY (UserId) REFERENCES Users(Id),
  INDEX IX_Rentals_BookOpen (BookId, ReturnedAt)
);

-- Usuário admin (hash de exemplo; gere um bcrypt real no app)
INSERT IGNORE INTO Users (Id, Email, PasswordHash, Name, CreatedAt)
VALUES (UUID(), 'admin@demo.com', '$2a$11$abcdefghijklmnopqrstuv', 'Admin', NOW());

INSERT IGNORE INTO Books (Id, Title, Author, Isbn, Description, CoverUrl, IsActive, CreatedAt) VALUES
(UUID(),'Clean Code','Robert C. Martin','9780132350884','A Handbook of Agile Software Craftsmanship',NULL,1, NOW()),
(UUID(),'Domain-Driven Design','Eric Evans','9780321125217','Tackling Complexity in the Heart of Software',NULL,1, NOW()),
(UUID(),'Refactoring','Martin Fowler','9780201485677','Improving the Design of Existing Code',NULL,1, NOW()),
(UUID(),'The Pragmatic Programmer','Andrew Hunt, David Thomas','9780201616224','Your Journey to Mastery',NULL,1, NOW()),
(UUID(),'Design Patterns','GoF','9780201633610','Elements of Reusable OO Software',NULL,1, NOW());
