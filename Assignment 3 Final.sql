--Question 1
Create Proc AddPatron
@id			int,
@card_id	int,
@fname	varchar(200),
@lnumber	varchar(200),
@id_number	varchar(200)

AS
Begin
	Begin transaction

		if Exists (select * from Patron where Patron_ID = @id)
			Begin
				--run update
				Update Patron
				set Card_ID = @card_id,
					Patron_FName = @fname,
					Patron_LNUmber = @lnumber,
					Patron_IDNumber = @id_number
				where Patron_ID = @id
			end
		else
			begin
				Insert into Patron (Patron_ID, Card_ID, Patron_FName, Patron_IDNumber, Patron_LNUmber)
				values (@id, @card_id, @fname, @id_number, @lnumber)
			end

		if (@@ERROR <> 0)
			begin
				rollback
				return
			end

	commit transaction;
End

--QUESTION 2

Create Proc UpdateDigitalBook
@book_licence		varchar(200),
@url				varchar(200),

@ddc_code			varchar(200),
@shelf				varchar(200),

@title				varchar(200),
@author				varchar(200),
@pages				int,
@copy				int

AS
Begin

	begin Transaction

		if Exists(
			select * from Item where Item_DDC_Code = @ddc_code
			)
				begin
					--run update
					update Item 
					set Item_DDC_code = @ddc_code, 
						Item_Shelf = @shelf

					update Book
					set Book_Title = @title, 
						Book_Author = @author,
						Book_PageCount = @pages,
						Book_Copy = @copy

					update Digital_Book
					set DBook_License = @book_licence, 
						DBook_URL_Link = @url
				end

				if (@@ERROR <> 0)
					begin
						rollback
						return
					end
		else
			begin
				insert into Item (Item_DDC_code, Item_Shelf)
				values (@ddc_code, @shelf)

				insert into Book (Book_Title, Book_Author, Book_PageCount, Book_Copy)
				values (@title, @author, @pages, @copy)

				insert into Digital_Book (DBook_License, DBook_URL_Link)
				values (@book_licence, @url)

				if (@@ERROR <> 0)
					begin
						rollback
						return
					end
			end

	commit Transaction
End

--QUESTION 3
Create Proc BookingClashes

AS
Begin
	select 
		V.VBook_ID,
        V.Patron_ID,
        V.VBook_StartDateTime,
        B.BP_StartDateTime,
        V.VBook_EndDateTime,
        B.BP_EndDateTime
	from VenueBooking as V
	Join Booking_Patron as B
	on V.VBook_ID = B.VBook_ID
	and B.BP_EndDateTime <> V.VBook_StartDateTime
	and B.BP_EndDateTime <> V.VBook_EndDateTime
End


--QUESTION 4


create table BookAuthor(
		Book_AuthorId int identity(1,1) PRIMARY KEY,
		Book_AuthorFName varchar(200),
		Book_AuthorLName varchar(200))
alter table Book
add Book_AuthorId int

alter table Book
add constraint FK_BookAuthor foreign key (Book_AuthorId)
references BookAuthor (Book_AuthorID)
on delete no action
on update cascade*/

Create Proc AddAuthor

AS
Begin
	INSERT INTO BookAuthor (Book_AuthorFName, Book_AuthorLName)
	SELECT DISTINCT
		LEFT(Book_Author, CHARINDEX(' ', Book_Author) - 1) AS FirstName,
		RIGHT(Book_Author, LEN(Book_Author) - CHARINDEX(' ', Book_Author)) AS LastName
	FROM Book
	WHERE Book_Author IS NOT NULL;

	UPDATE Book
	SET Book.Book_AuthorId = BA.Book_AuthorId
	FROM Book as B
	JOIN BookAuthor as BA
	  ON LEFT(B.Book_Author, CHARINDEX(' ', B.Book_Author) - 1) = BA.Book_AuthorFName
	 AND RIGHT(B.Book_Author, LEN(B.Book_Author) - CHARINDEX(' ', B.Book_Author)) = BA.Book_AuthorLName;

End*/

--QUESTION  5
Create Proc UnpopularItems 
As
Begin

	select I.Item_Id, I.Item_DDC_Code, I.Item_Shelf
	From Item as I
	Join Loan as L
	on L.Loan_ID is Null

	SELECT I.Item_Id, I.Item_DDC_Code, I.Item_Shelf
    FROM Item I
    WHERE I.Item_Id NOT IN (
        SELECT Item_Id FROM Loan WHERE Item_Id IS NOT NULL
    )

	SELECT I.Item_Id, I.Item_DDC_Code, I.Item_Shelf
    FROM Item I
    WHERE NOT EXISTS (
        SELECT 1 FROM Loan as L WHERE L.Item_Id = I.Item_Id
    )
	
End

