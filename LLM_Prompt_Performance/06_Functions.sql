/*==============================================================================
    FILE NAME   : 06_Functions.sql
    PROJECT     : LLM Prompt Performance Analytics
    AUTHOR      : Sweta Das (MCA Graduate)

    DESCRIPTION
    ----------------------------------------------------------------------------
    This script creates user-defined scalar functions for the LLM Prompt
    Performance Analytics database.

    The functions encapsulate reusable business logic that can be called from
    SQL queries, views, stored procedures, and reports.

    The functions include:
    • Calculating total tokens.
    • Estimating response cost.
    • Calculating the average rating of an AI model.
    • Counting the total prompts submitted by a user.
    • Retrieving the name of an AI model.

    Purpose:
    To demonstrate the implementation of reusable scalar functions for common
    calculations and lookups within the database.
==============================================================================*/


--=======================================================

-- Function 1 – Total Tokens

CREATE FUNCTION fn_TotalTokens
(
    @InputTokens INT,
    @OutputTokens INT
)

RETURNS INT

AS
BEGIN

    RETURN @InputTokens + @OutputTokens;

END;
GO

-- Verify the Function

SELECT dbo.fn_TotalTokens(250, 180) AS [Total Tokens];

--=======================================================

-- Function 2 – Response Cost

CREATE FUNCTION fn_ResponseCost
(
    @TotalTokens INT,
    @CostPer1KTokens DECIMAL(10,4)
)

RETURNS DECIMAL(10,4)

AS
BEGIN

    DECLARE @EstimatedCost DECIMAL(10,4);

    SET @EstimatedCost = (@TotalTokens / 1000.0) * @CostPer1KTokens;

    RETURN @EstimatedCost;

END;
GO

-- Verify the Function

SELECT dbo.fn_ResponseCost(1200, 0.0300) AS [Estimated Cost];

--=======================================================

-- Function 3 – Average Rating

CREATE FUNCTION fn_AverageRating
(
    @ModelID INT
)

RETURNS DECIMAL(5,2)

AS
BEGIN

    DECLARE @AverageRating DECIMAL(5,2);

    SELECT
        @AverageRating = AVG(CAST(RT.RatingValue AS DECIMAL(5,2)))
    FROM dbo.AI_Models AS M
    LEFT JOIN dbo.Prompts AS P
        ON M.ModelID = P.ModelID
    LEFT JOIN dbo.Responses AS R
        ON P.PromptID = R.PromptID
    LEFT JOIN dbo.Ratings AS RT
        ON R.ResponseID = RT.ResponseID
    WHERE M.ModelID = @ModelID;

    RETURN @AverageRating;

END;
GO

-- Verify the Function

SELECT dbo.fn_AverageRating(1) AS [Average Rating];

--=======================================================

-- Function 4 – Prompt Count

CREATE FUNCTION fn_UserPromptCount
(
    @UserID INT
)

RETURNS INT

AS
BEGIN

    DECLARE @PromptCount INT;

    SELECT
        @PromptCount = COUNT(PromptID)
    FROM dbo.Prompts
    WHERE UserID = @UserID;

    RETURN @PromptCount;

END;
GO

-- Verify the Function

SELECT dbo.fn_UserPromptCount(1) AS [Total Prompts];

--=======================================================

-- Function 5 – Model Name

CREATE FUNCTION fn_GetModelName
(
    @ModelID INT
)

RETURNS VARCHAR(100)

AS
BEGIN

    DECLARE @ModelName VARCHAR(100);

    SELECT
        @ModelName = ModelName
    FROM dbo.AI_Models
    WHERE ModelID = @ModelID;

    RETURN @ModelName;

END;
GO

-- Verify the Function

SELECT dbo.fn_GetModelName(1) AS [Model Name];