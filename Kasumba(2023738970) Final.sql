--Question 1
Create Trigger LateReturns
on Loan
After UPDATE
as
BEGIN
    insert into LateReturnFine (Patron_Id, Loan_Id, DaysLate)
    select 
        inserted.Patron_Id,
        inserted.Loan_Id,
        DATEDIFF(DAY, inserted.Loan_StartDateTime, inserted.Loan_EndDateTime) - 14
    from 
        inserted
    where 
        inserted.Loan_EndDateTime IS NOT NULL
        AND DATEDIFF(DAY, inserted.Loan_StartDateTime, inserted.Loan_EndDateTime) > 14;
END;


--Question 2
Create Function BooksOut 
(@item_id int)
Returns int
As 
BEGIN
	declare @copies int
	
	select @copies = COUNT(*)
    from Loan
    where Item_Id = @item_id
      and Loan_EndDateTime is null;

    RETURN @copies;
END

--Question 3
Create Proc BooksToLoan
@book_Title		varchar(200),
@author_lname	varchar(200)
As
BEGIN

	select DISTINCT B.Book_Title as 'Title',
			CONCAT(BA.Book_AuthorFName ,' ' ,BA.Book_AuthorLName) as 'Author',
			B.Book_Copy as 'Total Copies',
			(B.Book_Copy - dbo.BooksOut(I.Item_ID)) as 'Copies available'
	from Book as B
	Join BookAuthor as BA
		on B.Book_AuthorId = BA.Book_AuthorId
	Join Item as I
		on B.Item_ID = I.Item_ID
	and BA.Book_AuthorLName like '%'+@author_lname+'%' or B.Book_Title like '%'+@book_Title+'%'
END

EXEC dbo.BooksOnHand2 @book_Title = 'Cri', @author_lname = 'Noah';


--Question 4
Create View OverdueItems
As
	select P.Patron_Id AS 'Patron ID',
			P.Patron_FName AS 'Patron First Name',
			DATEADD(DAY, 14, L.Loan_StartDateTime) AS 'Due Date',
			DATEDIFF(DAY, DATEADD(DAY, 14, L.Loan_StartDateTime), GETDATE()) AS 'Days Overdue'
	from Loan as L
		Join Patron as P on L.Patron_Id = P.Patron_Id
		Join Item as I on L.Item_Id = I.Item_Id
	where L.Loan_EndDateTime is null 
		and DATEDIFF(DAY, L.Loan_StartDateTime, GETDATE()) > 14
	order by P.Patron_FName;
