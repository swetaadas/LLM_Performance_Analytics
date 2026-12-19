/*==============================================================================
    FILE NAME   : 01_Database_and_Table_Creation.sql
    PROJECT     : LLM Prompt Performance Analytics
    AUTHOR      : Sweta Das (MCA Graduate)

    DESCRIPTION
    ----------------------------------------------------------------------------
    This script creates the database schema for the LLM Prompt Performance
    Analytics project.

    The script includes:
    • Database creation.
    • Table creation with appropriate data types.
    • Primary Key constraints.
    • Foreign Key relationships.
    • UNIQUE constraints.
    • CHECK constraints.
    • DEFAULT constraints.
    • Referential integrity between related tables.

    The database consists of the following tables:
    - Users
    - AI_Models
    - Prompt_Categories
    - Sessions
    - Prompts
    - Responses
    - Performance_Metrics
    - Ratings
    - Tags
    - Prompt_Tags

    Purpose:
    To establish a normalized relational database structure for storing,
    managing, and analyzing LLM prompt interactions, AI responses, user
    feedback, and performance metrics.
==============================================================================*/

CREATE DATABASE LLM_Prompt_Performance_Analytics;
GO

USE LLM_Prompt_Performance_Analytics;
GO

-- =========================================================
-- 1. Users
-- =========================================================
CREATE TABLE Users (
    UserID       INT IDENTITY(1,1) PRIMARY KEY,
    UserName     VARCHAR(50)  NOT NULL UNIQUE,
    Email        VARCHAR(100) NOT NULL UNIQUE,
    UserRole     VARCHAR(20)  NOT NULL DEFAULT 'Student',
    JoinDate     DATE         NOT NULL DEFAULT GETDATE(),
    CONSTRAINT CHK_Users_Role CHECK (UserRole IN ('Student','Researcher','Developer','Admin'))
);
GO

-- =========================================================
-- 2. AI_Models
-- =========================================================
CREATE TABLE AI_Models (
    ModelID           INT IDENTITY(1,1) PRIMARY KEY,
    ModelName         VARCHAR(50) NOT NULL UNIQUE,
    Provider          VARCHAR(50) NOT NULL,
    CostPer1KTokens   DECIMAL(6,4) NOT NULL,
    MaxContextTokens  INT NOT NULL,
    CONSTRAINT CHK_Models_Cost CHECK (CostPer1KTokens >= 0)
);
GO

-- =========================================================
-- 3. Prompt_Categories
-- =========================================================
CREATE TABLE Prompt_Categories (
    CategoryID    INT IDENTITY(1,1) PRIMARY KEY,
    CategoryName  VARCHAR(50) NOT NULL UNIQUE
);
GO

-- =========================================================
-- 4. Sessions
-- =========================================================
CREATE TABLE Sessions (
    SessionID      INT IDENTITY(1,1) PRIMARY KEY,
    UserID         INT NOT NULL,
    SessionStart   DATETIME NOT NULL DEFAULT GETDATE(),
    SessionEnd     DATETIME NULL,
    DeviceType     VARCHAR(20) NOT NULL,
    CONSTRAINT FK_Sessions_Users FOREIGN KEY (UserID) REFERENCES Users(UserID),
    CONSTRAINT CHK_Sessions_Device CHECK (DeviceType IN ('Laptop','Mobile','Desktop','Tablet'))
);
GO

-- =========================================================
-- 5. Prompts
-- =========================================================
CREATE TABLE Prompts (
    PromptID     INT IDENTITY(1,1) PRIMARY KEY,
    SessionID    INT NOT NULL,
    UserID       INT NOT NULL,
    ModelID      INT NOT NULL,
    CategoryID   INT NOT NULL,
    PromptText   VARCHAR(500) NOT NULL,
    CreatedAt    DATETIME NOT NULL DEFAULT GETDATE(),
    CONSTRAINT FK_Prompts_Sessions   FOREIGN KEY (SessionID)  REFERENCES Sessions(SessionID),
    CONSTRAINT FK_Prompts_Users      FOREIGN KEY (UserID)     REFERENCES Users(UserID),
    CONSTRAINT FK_Prompts_Models     FOREIGN KEY (ModelID)    REFERENCES AI_Models(ModelID),
    CONSTRAINT FK_Prompts_Categories FOREIGN KEY (CategoryID) REFERENCES Prompt_Categories(CategoryID)
);
GO

-- =========================================================
-- 6. Responses
-- =========================================================
CREATE TABLE Responses (
    ResponseID    INT IDENTITY(1,1) PRIMARY KEY,
    PromptID      INT NOT NULL UNIQUE,
    ResponseText  VARCHAR(1000) NOT NULL,
    GeneratedAt   DATETIME NOT NULL DEFAULT GETDATE(),
    CONSTRAINT FK_Responses_Prompts FOREIGN KEY (PromptID) REFERENCES Prompts(PromptID)
);
GO

-- =========================================================
-- 7. Performance_Metrics
-- =========================================================
CREATE TABLE Performance_Metrics (
    MetricID           INT IDENTITY(1,1) PRIMARY KEY,
    ResponseID         INT NOT NULL UNIQUE,
    LatencyMs          INT NOT NULL,
    InputTokens         INT NOT NULL,
    OutputTokens        INT NOT NULL,
    TotalTokens         INT NOT NULL,
    EstimatedCost       DECIMAL(8,4) NOT NULL,
    ProcessingTimeSec   DECIMAL(6,2) NOT NULL,
    CONSTRAINT FK_Metrics_Responses FOREIGN KEY (ResponseID) REFERENCES Responses(ResponseID),
    CONSTRAINT CHK_Metrics_Latency CHECK (LatencyMs >= 0),
    CONSTRAINT CHK_Metrics_Tokens  CHECK (TotalTokens = InputTokens + OutputTokens)
);
GO

-- =========================================================
-- 8. Ratings
-- =========================================================
CREATE TABLE Ratings (
    RatingID      INT IDENTITY(1,1) PRIMARY KEY,
    ResponseID    INT NOT NULL,
    UserID        INT NOT NULL,
    RatingValue   TINYINT NOT NULL,
    Feedback      VARCHAR(20) NOT NULL,
    RatedAt       DATETIME NOT NULL DEFAULT GETDATE(),
    CONSTRAINT FK_Ratings_Responses FOREIGN KEY (ResponseID) REFERENCES Responses(ResponseID),
    CONSTRAINT FK_Ratings_Users     FOREIGN KEY (UserID)     REFERENCES Users(UserID),
    CONSTRAINT CHK_Ratings_Value CHECK (RatingValue BETWEEN 1 AND 5),
    CONSTRAINT CHK_Ratings_Feedback CHECK (Feedback IN ('Excellent','Helpful','Needs Improvement','Incorrect'))
);
GO

-- =========================================================
-- 9. Tags
-- =========================================================
CREATE TABLE Tags (
    TagID    INT IDENTITY(1,1) PRIMARY KEY,
    TagName  VARCHAR(30) NOT NULL UNIQUE
);
GO

-- =========================================================
-- 10. Prompt_Tags (Bridge Table)
-- =========================================================
CREATE TABLE Prompt_Tags (
    PromptID  INT NOT NULL,
    TagID     INT NOT NULL,
    CONSTRAINT PK_Prompt_Tags PRIMARY KEY (PromptID, TagID),
    CONSTRAINT FK_PromptTags_Prompts FOREIGN KEY (PromptID) REFERENCES Prompts(PromptID),
    CONSTRAINT FK_PromptTags_Tags    FOREIGN KEY (TagID)    REFERENCES Tags(TagID)
);
GO

