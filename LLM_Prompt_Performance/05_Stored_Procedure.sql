/*==============================================================================
    FILE NAME   : 05_Stored_Procedures.sql
    PROJECT     : LLM Prompt Performance Analytics
    AUTHOR      : Sweta Das (MCA Graduate)

    DESCRIPTION
    ----------------------------------------------------------------------------
    This script creates stored procedures for the LLM Prompt Performance
    Analytics database.

    The stored procedures encapsulate commonly used database operations,
    improving code reusability, maintainability, and security.

    The procedures include:
    • Adding a new user.
    • Adding a new prompt.
    • Retrieving AI model performance statistics.
    • Retrieving user activity statistics.
    • Retrieving prompt category statistics.

    Purpose:
    To demonstrate parameterized SQL programming using stored procedures for
    data insertion and analytical reporting.
==============================================================================*/


--=======================================================

-- Stored Procedure 1 – Add a New User

CREATE PROCEDURE sp_AddUser

    @UserName VARCHAR(50),
    @Email VARCHAR(100),
    @UserRole VARCHAR(20),
    @JoinDate DATE

AS
BEGIN

    INSERT INTO dbo.Users
    (
        UserName,
        Email,
        UserRole,
        JoinDate
    )
    VALUES
    (
        @UserName,
        @Email,
        @UserRole,
        @JoinDate
    );

END;
GO

-- Verify the Procedure

EXEC sp_AddUser
    @UserName = 'Rahul_Verma',
    @Email = 'rahul.verma@gmail.com',
    @UserRole = 'Student',
    @JoinDate = '2025-07-01';

SELECT *
FROM dbo.Users
WHERE UserName = 'Rahul_Verma';

--=======================================================

-- Stored Procedure 2 – Add a Complete Prompt

CREATE PROCEDURE sp_AddPrompt

    @SessionID INT,
    @UserID INT,
    @ModelID INT,
    @CategoryID INT,
    @PromptText NVARCHAR(MAX),
    @PromptTimestamp DATETIME

AS
BEGIN

    INSERT INTO dbo.Prompts
    (
        SessionID,
        UserID,
        ModelID,
        CategoryID,
        PromptText,
        PromptTimestamp
    )
    VALUES
    (
        @SessionID,
        @UserID,
        @ModelID,
        @CategoryID,
        @PromptText,
        @PromptTimestamp
    );

END;
GO

-- Verify the Procedure

EXEC sp_AddPrompt
    @SessionID = 1,
    @UserID = 1,
    @ModelID = 1,
    @CategoryID = 1,
    @PromptText = 'Explain the concept of Database Normalization.',
    @PromptTimestamp = GETDATE();

SELECT TOP 1 *
FROM dbo.Prompts
ORDER BY PromptID DESC;

--=======================================================

-- Stored Procedure 3 – Get Model Performance

CREATE PROCEDURE sp_GetModelPerformance

    @ModelID INT

AS
BEGIN

    SELECT

        M.ModelName,
        M.Provider,
        COUNT(DISTINCT R.ResponseID) AS [Total Responses],
        AVG(PM.LatencyMs) AS [Average Latency],
        AVG(RT.RatingValue) AS [Average Rating]

    FROM dbo.AI_Models AS M

    LEFT JOIN dbo.Prompts AS P
        ON M.ModelID = P.ModelID

    LEFT JOIN dbo.Responses AS R
        ON P.PromptID = R.PromptID

    LEFT JOIN dbo.Performance_Metrics AS PM
        ON R.ResponseID = PM.ResponseID

    LEFT JOIN dbo.Ratings AS RT
        ON R.ResponseID = RT.ResponseID

    WHERE M.ModelID = @ModelID

    GROUP BY
        M.ModelName,
        M.Provider;

END;
GO

-- Verify the Procedure

EXEC sp_GetModelPerformance
    @ModelID = 1;

--=======================================================

-- Stored Procedure 4 – Get User Activity

CREATE PROCEDURE sp_GetUserActivity

    @UserID INT

AS
BEGIN

    SELECT

        U.UserName,
        COUNT(DISTINCT S.SessionID) AS [Total Sessions],
        COUNT(DISTINCT P.PromptID) AS [Total Prompts],
        COUNT(DISTINCT R.ResponseID) AS [Total Responses],
        AVG(RT.RatingValue) AS [Average Rating]

    FROM dbo.Users AS U

    LEFT JOIN dbo.Sessions AS S
        ON U.UserID = S.UserID

    LEFT JOIN dbo.Prompts AS P
        ON S.SessionID = P.SessionID

    LEFT JOIN dbo.Responses AS R
        ON P.PromptID = R.PromptID

    LEFT JOIN dbo.Ratings AS RT
        ON R.ResponseID = RT.ResponseID

    WHERE U.UserID = @UserID

    GROUP BY
        U.UserName;

END;
GO

-- Verify the Procedure

EXEC sp_GetUserActivity
    @UserID = 1;

--=======================================================

-- Stored Procedure 5 – Get Category Statistics

CREATE PROCEDURE sp_GetCategoryStatistics

    @CategoryID INT

AS
BEGIN

    SELECT

        PC.CategoryName,
        COUNT(DISTINCT P.PromptID) AS [Total Prompts],
        AVG(RT.RatingValue) AS [Average Rating],
        AVG(PM.LatencyMs) AS [Average Latency]

    FROM dbo.Prompt_Categories AS PC

    LEFT JOIN dbo.Prompts AS P
        ON PC.CategoryID = P.CategoryID

    LEFT JOIN dbo.Responses AS R
        ON P.PromptID = R.PromptID

    LEFT JOIN dbo.Performance_Metrics AS PM
        ON R.ResponseID = PM.ResponseID

    LEFT JOIN dbo.Ratings AS RT
        ON R.ResponseID = RT.ResponseID

    WHERE PC.CategoryID = @CategoryID

    GROUP BY
        PC.CategoryName;

END;
GO

-- Verify the Procedure

EXEC sp_GetCategoryStatistics
    @CategoryID = 1;