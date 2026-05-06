


CREATE DATABASE IF NOT EXISTS STEM_History_Assessment;
USE STEM_History_Assessment;



CREATE TABLE countries (
    CountryID INT AUTO_INCREMENT PRIMARY KEY,
    CountryName VARCHAR(100) NOT NULL UNIQUE
);


CREATE TABLE fields (
    FieldID INT AUTO_INCREMENT PRIMARY KEY,
    FieldName VARCHAR(100) NOT NULL UNIQUE
);


CREATE TABLE scientists (
    ScientistID INT AUTO_INCREMENT PRIMARY KEY,
    FullName VARCHAR(255) NOT NULL,
    BirthYear INT,
    DeathYear INT, -- NULL means still alive
    CountryID INT,
    Bio TEXT,
    WorkedForNASA BOOLEAN DEFAULT FALSE,
    WorkedWithEinstein BOOLEAN DEFAULT FALSE,
    FOREIGN KEY (CountryID) REFERENCES countries(CountryID)
);

CREATE TABLE scientist_fields (
    ScientistID INT,
    FieldID INT,
    PRIMARY KEY (ScientistID, FieldID),
    FOREIGN KEY (ScientistID) REFERENCES scientists(ScientistID),
    FOREIGN KEY (FieldID) REFERENCES fields(FieldID)
);

CREATE TABLE rooms (
    RoomID INT AUTO_INCREMENT PRIMARY KEY,
    RoomName VARCHAR(100) NOT NULL,
    RoomType ENUM('Lecture room', 'Event room') NOT NULL
);

CREATE TABLE events (
    EventID INT AUTO_INCREMENT PRIMARY KEY,
    EventName VARCHAR(255) NOT NULL,
    SpeakerName VARCHAR(255) NOT NULL,
    EventDateTime DATETIME NOT NULL,
    MaxAttendees INT NOT NULL,
    RequiresTicket BOOLEAN DEFAULT FALSE,
    RoomID INT,
    FOREIGN KEY (RoomID) REFERENCES rooms(RoomID)
);


CREATE TABLE event_topics (
    EventID INT,
    ScientistID INT,
    PRIMARY KEY (EventID, ScientistID),
    FOREIGN KEY (EventID) REFERENCES events(EventID),
    FOREIGN KEY (ScientistID) REFERENCES scientists(ScientistID)
);

CREATE TABLE bookings (
    BookingID INT AUTO_INCREMENT PRIMARY KEY,
    EventID INT,
    AttendeeName VARCHAR(255) NOT NULL,
    NumberOfTickets INT NOT NULL,
    BookingDateTime DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (EventID) REFERENCES events(EventID)
);


INSERT IGNORE INTO countries (CountryName) VALUES 
('Britain'), ('France'), ('Egypt'), ('Germany'), ('Italy'), 
('Japan'), ('Poland'), ('Russia'), ('Serbia'), ('Sweden'), 
('USA'), ('Iran');

INSERT IGNORE INTO fields (FieldName) VALUES 
('Mathematics'), ('Computing'), ('Biology'), ('Physics'), ('Chemistry'), 
('Engineer'), ('Astronomy'), ('Aerospace'), ('Medicine');

INSERT INTO scientists (FullName, BirthYear, DeathYear, CountryID, Bio, WorkedForNASA, WorkedWithEinstein) VALUES
('Augusta Ada King (Lovelace)', 1815, 1852, 1, 'First published computer algorithm.', FALSE, FALSE),
('Mary Cartwright', 1900, 1998, 1, 'Chaos Theory and differential equations.', FALSE, FALSE),
('Rosalind Franklin', 1920, 1958, 1, 'X ray crystallography; DNA structure.', FALSE, FALSE),
('Hertha Ayrton', 1854, 1923, 1, 'Electric arcs; first female IEE member.', FALSE, FALSE),
('Dorothy Hodgkin', 1910, 1994, 1, 'Nobel Chemistry; vitamin B12, insulin.', FALSE, FALSE),
('Hypatia Alexandria', 360, 415, 3, 'Mathematician and astronomer.', FALSE, FALSE),
('Émilie du Châtelet', 1706, 1749, 2, 'Translated Newton''s Principia; energy conservation.', FALSE, FALSE),
('Marie-Sophie Germain', 1776, 1831, 2, 'Number theory; Fermat''s last theorem.', FALSE, FALSE),
('Irène Joliot-Curie', 1897, 1956, 2, 'Artificial radioactivity; nuclear fission.', FALSE, FALSE),
('Yvonne Choquet-Bruhat', 1923, NULL, 2, 'Einstein equations; supergravity.', FALSE, TRUE),
('Emmy Noether', 1882, 1935, 4, 'Noether''s theorem; symmetry and conservation.', FALSE, TRUE),
('Ida Noddack', 1896, 1978, 4, 'First proposed nuclear fission.', FALSE, FALSE),
('Maria Goeppert Mayer', 1906, 1972, 4, 'Nuclear shell model; Nobel Physics.', FALSE, FALSE),
('Maria Gaetana Agnesi', 1718, 1799, 5, 'First woman mathematics professor.', FALSE, FALSE),
('Fumiko Yonezawa', 1938, 2019, 6, 'Amorphous semiconductors; President of Physics Society Japan.', FALSE, FALSE),
('Marie Skłodowska Curie', 1867, 1934, 7, 'Radioactivity; discovered radium and polonium.', FALSE, FALSE),
('Julia Lermontova', 1846, 1919, 8, 'First Russian woman doctorate in chemistry.', FALSE, FALSE),
('Mileva Marić', 1875, 1948, 9, 'Collaborated with Einstein on relativity.', FALSE, TRUE),
('Sophia Brahe', 1559, 1643, 10, 'Astronomical observations with Tycho Brahe.', FALSE, FALSE),
('Maria Christina Bruhn', 1732, 1808, 10, 'Invented safe artillery canisters.', FALSE, FALSE),
('Grace Hopper', 1906, 1992, 11, 'COBOL; linker; debugging pioneer.', FALSE, FALSE),
('Stephanie Kwolek', 1923, 2014, 11, 'Inventor of Kevlar.', FALSE, FALSE),
('Katherine Johnson', 1918, 2020, 11, 'NASA orbital mechanics; Apollo missions.', TRUE, FALSE),
('Mary Jackson', 1921, 2005, 11, 'NASA''s first Black female engineer.', TRUE, FALSE),
('Sofya Kovalevskaya', 1850, 1891, 8, 'Cauchy Kovalevskaya theorem.', FALSE, FALSE),
('Maryam Mirzakhani', 1977, 2017, 12, 'Fields Medal; Riemann surfaces.', FALSE, FALSE);

INSERT INTO scientist_fields (ScientistID, FieldID) VALUES
(1, 1), (1, 2),   -- Lovelace: Mathematics, Computing
(2, 1),           -- Cartwright: Mathematics
(3, 3), (3, 4),   -- Franklin: Biology, Physics
(4, 6), (4, 1), (4, 4), -- Ayrton: Engineer, Mathematics, Physics
(5, 3), (5, 5),   -- Hodgkin: Biology, Chemistry
(6, 1), (6, 7),   -- Hypatia: Mathematics, Astronomy
(7, 1), (7, 4),   -- du Châtelet: Mathematics, Physics
(8, 1), (8, 4),   -- Germain: Mathematics, Physics
(9, 5), (9, 4),   -- Joliot-Curie: Chemistry, Physics
(10, 1), (10, 4), -- Choquet-Bruhat: Mathematics, Physics
(11, 1), (11, 4), -- Noether: Mathematics, Physics
(12, 5), (12, 4), -- Noddack: Chemistry, Physics
(13, 4),          -- Goeppert Mayer: Physics
(14, 1),          -- Agnesi: Mathematics
(15, 4), (15, 2), -- Yonezawa: Physics, Computing
(16, 4), (16, 5), -- Curie: Physics, Chemistry
(17, 5),          -- Lermontova: Chemistry
(18, 1), (18, 4), -- Marić: Mathematics, Physics
(19, 7), (19, 5), (19, 9), -- Brahe: Astronomy, Chemistry, Medicine
(20, 5),          -- Bruhn: Chemistry
(21, 2),          -- Hopper: Computing
(22, 5),          -- Kwolek: Chemistry
(23, 1), (23, 8), -- Johnson: Mathematics, Aerospace
(24, 1), (24, 8), -- Jackson: Mathematics, Aerospace
(25, 1),          -- Kovalevskaya: Mathematics
(26, 1);          -- Mirzakhani: Mathematics


INSERT INTO rooms (RoomName, RoomType) VALUES 
('The Lovelace Suite', 'Lecture room'),
('STEM Grand Hall', 'Event room');

INSERT INTO events (EventName, SpeakerName, EventDateTime, MaxAttendees, RequiresTicket, RoomID) VALUES 
('NASA''s Hidden Figures: A Tribute', 'Dr. Margot Shetterly', '2026-06-15 14:00:00', 100, TRUE, 1),
('The Future of Computing', 'Prof. Elizabeth Adams', '2026-07-10 18:30:00', 200, FALSE, 2);

INSERT INTO event_topics (EventID, ScientistID) VALUES 
(1, 23), (1, 24),
(2, 1), (2, 21);

DELIMITER //
CREATE PROCEDURE sp_BookTicket(
    IN p_EventID INT,
    IN p_AttendeeName VARCHAR(255),
    IN p_NumTickets INT
)
BEGIN
    DECLARE v_CurrentBookings INT;
    DECLARE v_MaxAttendees INT;
    
    SELECT IFNULL(SUM(NumberOfTickets), 0) INTO v_CurrentBookings
    FROM bookings WHERE EventID = p_EventID;
    
    SELECT MaxAttendees INTO v_MaxAttendees
    FROM events WHERE EventID = p_EventID;
    
    IF (v_CurrentBookings + p_NumTickets) <= v_MaxAttendees THEN
        INSERT INTO bookings (EventID, AttendeeName, NumberOfTickets)
        VALUES (p_EventID, p_AttendeeName, p_NumTickets);
        SELECT 'Booking successful' AS Message;
    ELSE
        SELECT 'Booking failed: not enough capacity' AS Message;
    END IF;
END //
DELIMITER ;

-- Q1. List all historical figures that were born in France
SELECT FullName FROM scientists s 
JOIN countries c ON s.CountryID = c.CountryID 
WHERE c.CountryName = 'France';

-- Q2. List all historical figures that contributed to Computing
SELECT s.FullName FROM scientists s 
JOIN scientist_fields sf ON s.ScientistID = sf.ScientistID 
JOIN fields f ON sf.FieldID = f.FieldID 
WHERE f.FieldName = 'Computing';

-- Q3. List all historical figures that contributed to more than 1 field
SELECT s.FullName, COUNT(sf.FieldID) AS NumberOfFields
FROM scientists s 
JOIN scientist_fields sf ON s.ScientistID = sf.ScientistID 
GROUP BY s.ScientistID 
HAVING COUNT(sf.FieldID) > 1;

-- Q4. Mary Jackson's death is incorrectly listed. Update this date to 2005
UPDATE scientists SET DeathYear = 2005 WHERE FullName = 'Mary Jackson';

-- Q5. List all historical figures who died before they were 40
SELECT FullName, (DeathYear - BirthYear) AS AgeAtDeath 
FROM scientists 
WHERE DeathYear IS NOT NULL AND (DeathYear - BirthYear) < 40;

-- Q6. Which countries have the most historical figures listed
SELECT c.CountryName, COUNT(s.ScientistID) AS TotalCount 
FROM countries c 
JOIN scientists s ON c.CountryID = s.CountryID 
GROUP BY c.CountryName 
ORDER BY TotalCount DESC;

-- Q7. Are any historical figures still alive? If so who
SELECT FullName FROM scientists WHERE DeathYear IS NULL;

-- Q8. Which historical figures worked for NASA
SELECT FullName FROM scientists WHERE WorkedForNASA = TRUE;

-- Q9. Which historical figures worked with Einstein?
SELECT FullName FROM scientists WHERE WorkedWithEinstein = TRUE;

-- Q10. Which countries have the most fields of research contributions
SELECT c.CountryName, COUNT(DISTINCT sf.FieldID) AS UniqueFields 
FROM countries c 
JOIN scientists s ON c.CountryID = s.CountryID 
JOIN scientist_fields sf ON s.ScientistID = sf.ScientistID
GROUP BY c.CountryName 
ORDER BY UniqueFields DESC;