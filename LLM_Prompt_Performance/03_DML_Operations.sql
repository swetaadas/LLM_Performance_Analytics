/*==============================================================================
    FILE NAME   : 03_DML_Operations.sql
    PROJECT     : LLM Prompt Performance Analytics
    AUTHOR      : Sweta Das (MCA Graduate)

    DESCRIPTION
    ----------------------------------------------------------------------------
    This script demonstrates Data Manipulation Language (DML) operations for the
    LLM Prompt Performance Analytics database.

    The script includes:
    • INSERT operations to add new records.
    • UPDATE operations to modify existing records.
    • DELETE operations to remove records.
    • Verification queries after each operation.
    • BEGIN TRANSACTION and ROLLBACK statements to safely test queries without
      permanently modifying the database.

    The operations cover multiple tables including:
    - Users
    - AI_Models
    - Prompt_Categories
    - Sessions
    - Prompts
    - Responses
    - Performance_Metrics
    - Ratings
    - Tags

    Purpose:
    To demonstrate practical SQL DML concepts while maintaining referential
    integrity and following safe transaction handling practices.
==============================================================================*/


-- 01. Insert a new user into the Users table.

SET IDENTITY_INSERT dbo.Users ON;

BEGIN TRANSACTION;

-- Before adding the user table values
SELECT * FROM dbo.Users;

INSERT INTO dbo.Users
(
    UserID,
    UserName,
    Email,
    UserRole,
    JoinDate
)
VALUES
(
    51,
    'sweta_das51',
    'sweta.das51@gmail.com',
    'Developer',
    '2025-02-12'
);

-- Verify that the new user has been inserted successfully.
SELECT *
FROM dbo.Users
WHERE UserID = 51;

ROLLBACK;

SET IDENTITY_INSERT dbo.Users OFF;


-- 02. Add a new AI model and associate it with an existing provider.

SET IDENTITY_INSERT dbo.AI_Models ON;

BEGIN TRANSACTION;

-- Before the changes
SELECT * FROM dbo.AI_Models;

INSERT INTO dbo.AI_Models
(
    ModelID,
    ModelName,
    [Provider],
    CostPer1KTokens,
    MaxContextTokens
)
VALUES
(
    9,
    'Gemini 3.1 Pro',
    'Google',
    0.0340,
    256000
);

-- Verify that the new AI Model has been inserted successfully.
SELECT *
FROM dbo.AI_Models
WHERE ModelID = 9;

ROLLBACK;

SET IDENTITY_INSERT dbo.AI_Models OFF;


-- 03. Insert a new prompt category named Data Visualization.

SET IDENTITY_INSERT dbo.Prompt_Categories ON;

BEGIN TRANSACTION;

-- Before the changes
SELECT *
FROM dbo.Prompt_Categories
ORDER BY CategoryID;

INSERT INTO dbo.Prompt_Categories
(
    CategoryID,
    CategoryName
)
VALUES
(
    9,
    'Data Visualization'
);

-- Verify that the new category has been inserted successfully.
SELECT *
FROM dbo.Prompt_Categories
WHERE CategoryID = 9;

ROLLBACK;

SET IDENTITY_INSERT dbo.Prompt_Categories OFF;


-- 04. Create a new session for an existing user.

BEGIN TRANSACTION;

-- Before the changes
SELECT * FROM dbo.Sessions;

INSERT INTO dbo.Sessions
(
    UserID,
    SessionStart,
    DeviceType
)
VALUES
(
    7,
    GETDATE(),
    'Desktop'
);

-- Verify the new session
SELECT TOP 1 *
FROM dbo.Sessions
ORDER BY SessionID DESC;

ROLLBACK;


-- 05. Insert a new prompt linked to an existing session.

BEGIN TRANSACTION;

-- Before the changes
SELECT * FROM dbo.Prompts;

INSERT INTO dbo.Prompts
(
    SessionID,
    UserID,
    ModelID,
    CategoryID,
    PromptText
)
VALUES
(
    15,
    7,
    2,
    3,
    'Explain normalization with examples.'
);

-- Verify the new prompt
SELECT TOP 1 *
FROM dbo.Prompts
ORDER BY PromptID DESC;

ROLLBACK;

-- 06. Update a user's role.

BEGIN TRANSACTION;

-- Before the changes
select * from dbo.Users

update dbo.Users
set UserName = 'aarush_taluja50'
where UserID = 50;

-- Verify the new prompt
SELECT TOP 1 * 
FROM dbo.Users
ORDER BY UserID desc;

ROLLBACK;

-- 07. Rename an existing prompt category.

BEGIN TRANSACTION;

-- Before the changes
select * from dbo.Prompt_Categories

update dbo.Prompt_Categories
set CategoryName = 'DSA'
where CategoryName = 'System Design';

-- Verify the new prompt
SELECT TOP 1 * 
FROM dbo.Prompt_Categories
ORDER BY CategoryID desc;

ROLLBACK;

-- 08. Update the cost per 1000 tokens for an AI model.

BEGIN TRANSACTION;

-- Before the changes
SELECT *
FROM dbo.AI_Models;

UPDATE dbo.AI_Models
SET CostPer1KTokens = 0.0400
WHERE ModelName = 'GPT-4 Turbo';

-- Verify the update
SELECT *
FROM dbo.AI_Models
WHERE ModelName = 'GPT-4 Turbo';

ROLLBACK;


-- 09. Correct the text of an existing prompt.

BEGIN TRANSACTION;

-- Before the changes
SELECT *
FROM dbo.Prompts;

UPDATE dbo.Prompts
SET PromptText = 'Explain normalization with real-world examples.'
WHERE PromptID = 10;

-- Verify the update
SELECT *
FROM dbo.Prompts
WHERE PromptID = 10;

ROLLBACK;


-- 10. Change a user's rating from 3 to 5.

BEGIN TRANSACTION;

-- Before the changes
SELECT *
FROM dbo.Ratings;

UPDATE dbo.Ratings
SET RatingValue = 5
WHERE RatingValue = 3
AND UserID = 7;

-- Verify the update
SELECT *
FROM dbo.Ratings
WHERE UserID = 7;

ROLLBACK;


-- 11. Delete a tag that is not associated with any prompt.

BEGIN TRANSACTION;

-- Before the changes
SELECT *
FROM dbo.Tags;

DELETE FROM dbo.Tags
WHERE TagID IN
(
    SELECT T.TagID
    FROM dbo.Tags T
    LEFT JOIN dbo.Prompt_Tags PT
        ON T.TagID = PT.TagID
    WHERE PT.TagID IS NULL
);

-- Verify the deletion
SELECT *
FROM dbo.Tags;

ROLLBACK;


-- 12. Delete a session that contains no prompts.

BEGIN TRANSACTION;

-- Before the changes
SELECT *
FROM dbo.Sessions;

DELETE FROM dbo.Sessions
WHERE SessionID = 20;

-- Verify the deletion
SELECT *
FROM dbo.Sessions
WHERE SessionID = 20;

ROLLBACK;


-- 13. Delete a user who has never created a session.

BEGIN TRANSACTION;

-- Before the changes
SELECT *
FROM dbo.Users;

DELETE FROM dbo.Users
WHERE UserID = 51;

-- Verify the deletion
SELECT *
FROM dbo.Users
WHERE UserID = 51;

ROLLBACK;


-- 14. Delete performance records with latency greater than 4500 ms.

BEGIN TRANSACTION;

-- Before the changes
SELECT *
FROM dbo.Performance_Metrics
WHERE LatencyMs > 1500;

DELETE FROM dbo.Performance_Metrics
WHERE LatencyMs > 1500;

-- Verify the deletion
SELECT *
FROM dbo.Performance_Metrics
WHERE LatencyMs > 1500;

ROLLBACK;


-- 15. Remove all temporary test data that you inserted during practice.

BEGIN TRANSACTION;

-- Before the changes
SELECT *
FROM dbo.Users
WHERE UserID = 51;

SELECT *
FROM dbo.AI_Models
WHERE ModelID = 9;

SELECT *
FROM dbo.Prompt_Categories
WHERE CategoryID = 9;

DELETE FROM dbo.Users
WHERE UserID = 51;

DELETE FROM dbo.AI_Models
WHERE ModelID = 9;

DELETE FROM dbo.Prompt_Categories
WHERE CategoryID = 9;

-- Verify the deletion
SELECT *
FROM dbo.Users
WHERE UserID = 51;

SELECT *
FROM dbo.AI_Models
WHERE ModelID = 9;

SELECT *
FROM dbo.Prompt_Categories
WHERE CategoryID = 9;

ROLLBACK;