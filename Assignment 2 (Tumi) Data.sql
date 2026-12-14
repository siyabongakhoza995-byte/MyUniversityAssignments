-- Insert into Library_Staff
INSERT INTO Library_Staff (LStaff_ID, LStaff_FirstName, LStaff_LastName, LStaff_IDNumber, LStaff_Emp_Number, LStaff_YearOfService) VALUES
(1, 'Johan', 'Van der Merwe', '8501014567890', 'EMP001', 12),
(2, 'Mpho', 'Mokgosi', '9002025678901', 'EMP002', 8),
(3, 'Naledi', 'Ngcobo', '8703036789012', 'EMP003', 10),
(4, 'Thabo', 'Seboko', '9204047890123', 'EMP004', 5),
(5, 'Lerato', 'Mokoena', '8905058901234', 'EMP005', 7);

-- Insert into Librarian (Subset of Library_Staff)
INSERT INTO Librarian (LStaff_ID, Lib_Section, Lib_Degree) VALUES
(1, 'African Studies', 'Masters in Library Science'),
(2, 'Engineering', 'Bachelors in Library and Information Science'),
(3, 'Law and Government', 'Masters in Information Management'),
(4, 'Medical Sciences', 'Bachelors in Library Science'),
(5, 'Education', 'Diploma in Library Science');

-- Insert into Assistant (Subset of Library_Staff)
INSERT INTO Assistant (LStaff_ID, Ass_Hour, Ass_HireDate) VALUES
(1, '08:00 - 12:00', '2021-01-15'),
(2, '12:00 - 16:00', '2019-06-10'),
(3, '14:00 - 18:00', '2020-09-20'),
(4, '09:00 - 13:00', '2022-03-05'),
(5, '10:00 - 14:00', '2023-07-30');

-- Insert into Card
INSERT INTO Card (Card_ID, Card_Number, Card_ValidDate, Card_IsStaff, Card_IsStudent) VALUES
(1, 'C001', '2026-12-31', 1, 0),
(2, 'C002', '2025-06-15', 1, 0),
(3, 'C003', '2026-08-20', 0, 1),
(4, 'C004', '2025-10-05', 0, 1),
(5, 'C005', '2026-09-10', 1, 0);

-- Insert into Patron
INSERT INTO Patron (Patron_ID, Card_ID, Patron_FName, Patron_LNumber, Patron_IDNumber) VALUES
(1, 1, 'Tshepo', 'P1001', '9501012345678'),
(2, 2, 'Boitumelo', 'P1002', '9602023456789'),
(3, 3, 'Kabelo', 'P1003', '9703034567890'),
(4, 4, 'Refilwe', 'P1004', '9804045678901'),
(5, 5, 'Sibusiso', 'P1005', '9905056789012');

-- Insert into Loan_Status
INSERT INTO Loan_Status (Loan_Status_ID, LoanStatus, LoanStatus_Desc) VALUES
(1, 'Borrowed', 'Item is currently on loan'),
(2, 'Returned', 'Item has been returned'),
(3, 'Overdue', 'Item is overdue'),
(4, 'Lost', 'Item has been lost'),
(5, 'Damaged', 'Item has been damaged');

-- Insert into Loan
INSERT INTO Loan (Loan_ID, Patron_ID, Item_ID, Loan_Status_ID, LStaff_ID, Loan_StartDateTime, Loan_EndDateTime) VALUES
(1, 1, 1, 3, 1, '2024-03-01 10:00:00', '2024-03-15 10:00:00'),
(2, 4, 2, 2, 5, '2024-03-05 14:00:00', '2024-03-20 14:00:00'),
(3, 3, 3, 5, 3, '2024-03-10 09:00:00', '2024-03-24 09:00:00'),
(4, 2, 4, 4, 4, '2024-03-15 13:00:00', '2024-03-30 13:00:00'),
(5, 5, 5, 5, 1, '2024-03-20 18:00:00', '2024-04-05 18:00:00');

-- Insert into Venue (Relevant to Bloemfontein)
INSERT INTO Venue (Venue_ID, Venue_LocationGPS, Venue_Room, Venue_Level, Venue_Building, Venue_Campus) VALUES
(1, '-29.1183, 26.2194', 'Room 101', '1', 'Library Building', 'UFS Main Campus'),
(2, '-29.1178, 26.2169', 'Room 202', '2', 'Science Block', 'UFS Main Campus'),
(3, '-29.1205, 26.2221', 'Room 305', '3', 'Humanities Building', 'UFS South Campus'),
(4, '-29.1159, 26.2187', 'Room G12', 'Ground', 'Admin Block', 'UFS Main Campus'),
(5, '-29.1234, 26.2245', 'Room B2', 'Basement', 'Engineering Complex', 'UFS South Campus');

-- Insert into VenueBooking
INSERT INTO VenueBooking (VBook_ID, Venue_ID, Patron_ID, LStaff_ID, VBook_Reason, VBook_StartDateTime, VBook_EndDateTime, VBook_Attendance) VALUES
(1, 1, 1, 1, 'Study Group', '2024-03-10 10:00:00', '2024-03-10 12:00:00', 5),
(2, 2, 2, 2, 'Seminar', '2024-03-15 14:00:00', '2024-03-15 16:00:00', 20),
(3, 3, 3, 3, 'Workshop', '2024-03-20 09:00:00', '2024-03-20 11:00:00', 15),
(4, 4, 4, 4, 'Conference', '2024-03-25 13:00:00', '2024-03-25 17:00:00', 50),
(5, 5, 5, 5, 'Book Club', '2024-03-30 18:00:00', '2024-03-30 20:00:00', 10);

-- Insert into Equipment
INSERT INTO Equipment (Equipment_ID, Equipment_Value, Equipment_Desc, Venue_ID) VALUES
(1, 'Laptop', 'HP EliteBook 850', 1),
(2, 'Projector', 'Epson EB-X49', 2),
(3, 'Microphone', 'Wireless Handheld Mic', 3),
(4, 'Speaker', 'Bose Sound System', 4),
(5, 'Whiteboard', 'Magnetic 6ft x 4ft', 5);

-- Insert into Item
INSERT INTO Item (Item_ID, Item_DDC_Code, Item_Shelf) VALUES
(1, '500.1', 'A1'),
(2, '700.3', 'B2'),
(3, '900.5', 'C3'),
(4, '300.2', 'D4'),
(5, '100.4', 'E5');

-- Insert into Book
INSERT INTO Book (Item_ID, DBook_ID, Book_Title, Book_Author, Book_PageCount, Book_Copy) VALUES
(1, NULL, 'Long Walk to Freedom', 'Nelson Mandela', 656, 2),
(2, NULL, 'Born a Crime', 'Trevor Noah', 304, 3),
(3, NULL, 'Disgrace', 'J.M. Coetzee', 220, 1),
(4, NULL, 'Cry, the Beloved Country', 'Alan Paton', 312, 2),
(5, NULL, 'July’s People', 'Nadine Gordimer', 160, 1);

-- Insert into Digital_Book
INSERT INTO Digital_Book (DBook_ID, DBook_License, DBook_URL_Link) VALUES
(1, 'LICENSE-2024-001', 'https://ufs-library.co.za/digital-books/long-walk-to-freedom'),
(2, 'LICENSE-2024-002', 'https://ufs-library.co.za/digital-books/born-a-crime'),
(3, 'LICENSE-2024-003', 'https://ufs-library.co.za/digital-books/disgrace'),
(4, 'LICENSE-2024-004', 'https://ufs-library.co.za/digital-books/cry-the-beloved-country'),
(5, 'LICENSE-2024-005', 'https://ufs-library.co.za/digital-books/julys-people');

-- Insert into Movie
INSERT INTO Movie (Item_ID, Movie_Title, Movie_PlayTime, Movie_AgeRestriction, Movie_Genre) VALUES
(1, 'Tsotsi', '01:34:00', '16', 'Drama'),
(2, 'District 9', '01:52:00', '13', 'Sci-Fi'),
(3, 'Invictus', '02:14:00', 'PG', 'Sports/Drama'),
(4, 'Hotel Rwanda', '02:01:00', '13', 'History/Drama'),
(5, 'Blood Diamond', '02:23:00', '16', 'Action/Drama');

-- Insert into Booking_Patron
INSERT INTO Booking_Patron (BP_ID, Patron_ID, VBook_ID, BP_StartDateTime, BP_EndDateTime) VALUES
(1, 2, 4, '2024-03-10 11:00:00', '2024-03-10 13:00:00'),
(2, 2, 2, '2024-03-15 15:00:00', '2024-03-15 17:00:00'),
(3, 3, 3, '2024-03-20 10:00:00', '2024-03-20 12:00:00'),
(4, 1, 5, '2024-03-25 14:00:00', '2024-03-25 18:00:00'),
(5, 5, 2, '2024-03-30 19:00:00', '2024-03-30 21:00:00');

-- Insert into Boardgame
INSERT INTO Boardgame (Item_ID, Boardgame_PlayTime, Boardgame_MinPlayers, Boardgame_MaxPlayers, Boardgame_Title, Boardgame_Author) VALUES
(1, '00:45:00', 2, 4, '30 Seconds', 'Calie Esterhuyse'),
(2, '01:30:00', 3, 6, 'Scrabble', 'Alfred Mosher Butts'),
(3, '00:25:00', 2, 8, 'UNO', 'Merle Robbins'),
(4, '00:50:00', 2, 4, 'Monopoly South Africa Edition', 'Hasbro'),
(5, '01:10:00', 2, 6, 'Chess', 'Unknown');
