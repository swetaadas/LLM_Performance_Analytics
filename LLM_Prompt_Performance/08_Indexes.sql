/*==============================================================================
    FILE NAME   : 08_Indexes.sql
    PROJECT     : LLM Prompt Performance Analytics
    AUTHOR      : Sweta Das (MCA Graduate)

    DESCRIPTION
    ----------------------------------------------------------------------------
    This script creates non-clustered indexes for the LLM Prompt Performance
    Analytics database.

    The indexes improve query performance by reducing search time and
    optimizing joins, filtering, and lookup operations on frequently accessed
    columns.

    The indexes include:
    • User email lookup.
    • Prompt retrieval by user.
    • Prompt retrieval by AI model.
    • Response lookup by prompt.
    • Rating lookup by response.
    • Session lookup by user.

    Purpose:
    To demonstrate index creation for improving query performance and
    optimizing data retrieval in relational databases.
==============================================================================*/


--=======================================================

-- Index 1 – User Lookup

CREATE NONCLUSTERED INDEX IX_Users_Email
ON dbo.Users
(
    Email
);

-- Verify the Index

EXEC sp_helpindex 'dbo.Users';

--=======================================================

-- Index 2 – Prompt Search

CREATE NONCLUSTERED INDEX IX_Prompts_UserID
ON dbo.Prompts
(
    UserID
);

-- Verify the Index

EXEC sp_helpindex 'dbo.Prompts';

--=======================================================

-- Index 3 – Model Performance

CREATE NONCLUSTERED INDEX IX_Prompts_ModelID
ON dbo.Prompts
(
    ModelID
);

-- Verify the Index

EXEC sp_helpindex 'dbo.Prompts';

--=======================================================

-- Index 4 – Response Lookup

CREATE NONCLUSTERED INDEX IX_Responses_PromptID
ON dbo.Responses
(
    PromptID
);

-- Verify the Index

EXEC sp_helpindex 'dbo.Responses';

--=======================================================

-- Index 5 – Ratings

CREATE NONCLUSTERED INDEX IX_Ratings_ResponseID
ON dbo.Ratings
(
    ResponseID
);

-- Verify the Index

EXEC sp_helpindex 'dbo.Ratings';

--=======================================================

-- Index 6 – Sessions

CREATE NONCLUSTERED INDEX IX_Sessions_UserID
ON dbo.Sessions
(
    UserID
);

-- Verify the Index

EXEC sp_helpindex 'dbo.Sessions';