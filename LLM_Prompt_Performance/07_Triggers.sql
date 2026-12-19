/*==============================================================================
    FILE NAME   : 07_Triggers.sql
    PROJECT     : LLM Prompt Performance Analytics
    AUTHOR      : Sweta Das (MCA Graduate)

    DESCRIPTION
    ----------------------------------------------------------------------------
    This script creates database triggers for the LLM Prompt Performance
    Analytics database.

    The triggers enforce business rules, maintain audit logs, prevent invalid
    operations, and automatically update data when changes occur.

    The triggers include:
    • Rating validation.
    • Logging deleted prompts.
    • Updating response modification timestamp.
    • Preventing deletion of AI models currently in use.
    • Auditing user information updates.

    Purpose:
    To demonstrate the use of DML and INSTEAD OF triggers for maintaining data
    integrity, auditing, and enforcing business rules.
==============================================================================*/


--=======================================================

-- Trigger 1 – Prevent Invalid Ratings

CREATE TRIGGER tr_ValidateRating
ON dbo.Ratings
AFTER INSERT, UPDATE
AS
BEGIN

    IF EXISTS
    (
        SELECT *
        FROM inserted
        WHERE RatingValue NOT BETWEEN 1 AND 5
    )
    BEGIN

        RAISERROR ('Rating must be between 1 and 5.',16,1);

        ROLLBACK TRANSACTION;

    END;

END;
GO

-- Verify the Trigger

INSERT INTO dbo.Ratings
(
    ResponseID,
    UserID,
    RatingValue,
    Feedback
)
VALUES
(
    1,
    1,
    6,
    'Invalid Rating'
);

--=======================================================

-- Trigger 2 – Log Deleted Prompts

CREATE TABLE DeletedPromptsLog
(
    LogID INT IDENTITY(1,1) PRIMARY KEY,
    PromptID INT,
    UserID INT,
    PromptText NVARCHAR(MAX),
    DeletedDate DATETIME,
    DeletedBy VARCHAR(100)
);
GO

CREATE TRIGGER tr_LogDeletedPrompt
ON dbo.Prompts
AFTER DELETE
AS
BEGIN

    INSERT INTO DeletedPromptsLog
    (
        PromptID,
        UserID,
        PromptText,
        DeletedDate,
        DeletedBy
    )

    SELECT
        PromptID,
        UserID,
        PromptText,
        GETDATE(),
        SYSTEM_USER
    FROM deleted;

END;
GO

-- Verify the Trigger

DELETE FROM dbo.Prompts
WHERE PromptID = 1;

SELECT *
FROM DeletedPromptsLog;

ROLLBACK;

--=======================================================

-- Trigger 3 – Update Response Timestamp

ALTER TABLE dbo.Responses
ADD LastModified DATETIME NULL;
GO

CREATE TRIGGER tr_UpdateResponseModifiedDate
ON dbo.Responses
AFTER UPDATE
AS
BEGIN

    UPDATE R
    SET LastModified = GETDATE()

    FROM dbo.Responses AS R
    INNER JOIN inserted AS I
        ON R.ResponseID = I.ResponseID;

END;
GO

-- Verify the Trigger

UPDATE dbo.Responses
SET ResponseText = 'Updated Response'
WHERE ResponseID = 1;

SELECT
    ResponseID,
    LastModified
FROM dbo.Responses
WHERE ResponseID = 1;

--=======================================================

-- Trigger 4 – Prevent Deleting AI Models in Use

CREATE TRIGGER tr_PreventModelDeletion
ON dbo.AI_Models
INSTEAD OF DELETE
AS
BEGIN

    IF EXISTS
    (
        SELECT *
        FROM deleted D
        INNER JOIN dbo.Prompts P
            ON D.ModelID = P.ModelID
    )
    BEGIN

        RAISERROR ('Cannot delete AI Model because it is currently used by one or more prompts.',16,1);

        RETURN;

    END;

    DELETE FROM dbo.AI_Models
    WHERE ModelID IN
    (
        SELECT ModelID
        FROM deleted
    );

END;
GO

-- Verify the Trigger

DELETE FROM dbo.AI_Models
WHERE ModelID = 1;

--=======================================================

-- Trigger 5 – Audit User Updates

CREATE TABLE UserAuditLog
(
    AuditID INT IDENTITY(1,1) PRIMARY KEY,
    UserID INT,
    OldUserName VARCHAR(50),
    OldEmail VARCHAR(100),
    OldRole VARCHAR(20),
    UpdatedOn DATETIME
);
GO

CREATE TRIGGER tr_AuditUserUpdate
ON dbo.Users
AFTER UPDATE
AS
BEGIN

    INSERT INTO UserAuditLog
    (
        UserID,
        OldUserName,
        OldEmail,
        OldRole,
        UpdatedOn
    )

    SELECT
        UserID,
        UserName,
        Email,
        UserRole,
        GETDATE()
    FROM deleted;

END;
GO

-- Verify the Trigger

UPDATE dbo.Users
SET UserRole = 'Developer'
WHERE UserID = 1;

SELECT *
FROM UserAuditLog;