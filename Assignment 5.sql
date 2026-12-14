
--Question 1
Create Proc GetBoardgames
As
BEGIN

    CREATE TABLE #tempGames (
        Title		VARCHAR(255),
        PlayTime	INT,
        MinPlayers	INT,
        MaxPlayers	INT
    );

    BULK INSERT #tempGames
    FROM 'BoardGames.txt'
    WITH (
        FIELDTERMINATOR = '|',
        ROWTERMINATOR = '\n'
    );

    select DISTINCT(Title), PlayTime, MinPlayers, MaxPlayers
    into #tempGames2
    From #tempGames;

    drop table #tempGames;

    select * from #tempGames2
END;


--Question 2

Create Proc Insert_Boardgames
As
BEGIN

    declare 
        @title		varchar(200),
        @playTime	int,
        @minPlayers int,
        @maxPlayers int,
        @item_ID	int;

    -- Cursor to iterate over each row in the temporary table
    declare boardgame_cursor cursor for
        select Title, PlayTime, MinPlayers, MaxPlayers
        From #tempGames;

    OPEN boardgame_cursor;

    FETCH NEXT FROM boardgame_cursor 
    INTO @Title, @PlayTime, @MinPlayers, @MaxPlayers;

    while @@FETCH_STATUS = 0
    Begin
        Insert into Item (Item_DDC_Code, Item_Shelf)
        values (NULL, '999');

        set @Item_ID = SCOPE_IDENTITY();

        Insert into Boardgame (
            Boardgame_PlayTime, 
            Boardgame_MinPlayers, 
            Boardgame_MaxPlayers, 
            Boardgame_Title, 
            Boardgame_Author
        )
        values (
            CAST(CONCAT(FLOOR(@PlayTime / 60), ':', @PlayTime % 60, ':00') as time),
            @MinPlayers,
            @MaxPlayers,
            @Title,
            null
        );

        FETCH NEXT FROM boardgame_cursor 
        INTO @Title, @PlayTime, @MinPlayers, @MaxPlayers;
    End;

    CLOSE boardgame_cursor;
    DEALLOCATE boardgame_cursor;

    PRINT('Board games and items added successfully without using OUTPUT.');
END;
