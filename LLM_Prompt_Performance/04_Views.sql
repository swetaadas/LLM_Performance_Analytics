select * from dbo.AI_Models
select * from dbo.Performance_Metrics
select * from dbo.Prompts 
select * from dbo.Responses
select * from dbo.Ratings


-- View 1 – User Activity Summary

CREATE VIEW vw_UserActivitySummary AS

SELECT
    U.UserID,
    U.UserName,
    U.Email,
    COUNT(DISTINCT S.SessionID) AS TotalSessions,
    COUNT(DISTINCT P.PromptID) AS TotalPrompts,
    COUNT(DISTINCT R.ResponseID) AS TotalResponses
FROM dbo.Users AS U
LEFT JOIN dbo.Sessions AS S
    ON U.UserID = S.UserID
LEFT JOIN dbo.Prompts AS P
    ON S.SessionID = P.SessionID
LEFT JOIN dbo.Responses AS R
    ON P.PromptID = R.PromptID
GROUP BY
    U.UserID,
    U.UserName,
    U.Email


-- Verify the View 

SELECT *
FROM vw_UserActivitySummary
ORDER BY UserID;

--=======================================================

-- View 2 – Model Performance

CREATE VIEW vw_ModelPerformance AS

SELECT
    M.ModelName,
    M.[Provider],
    COUNT(DISTINCT R.ResponseID) as [Total Responses Generated],
    AVG(PM.LatencyMS) as [Average Latency],
    M.CostPer1KTokens as [Average Cost Per 1K Tokens],
    AVG(RT.RatingValue) as [Average Rating]
FROM dbo.AI_Models AS M
LEFT JOIN dbo.Prompts AS P
    ON M.ModelID = P.ModelID
LEFT JOIN dbo.Responses AS R
    ON P.PromptID = R.PromptID
LEFT JOIN dbo.Performance_Metrics AS PM
    ON R.ResponseID = PM.ResponseID
LEFT JOIN dbo.Ratings AS RT
    ON R.ResponseID = RT.ResponseID
GROUP BY
    M.ModelName,
    M.[Provider],
    M.CostPer1KTokens


-- Verify the View 

SELECT *
FROM vw_ModelPerformance

--=======================================================

-- View 3 – Prompt Analytics

CREATE VIEW vw_PromptAnalytics AS

SELECT
    P.PromptID,
    P.PromptText,
    PC.CategoryName,
    M.ModelName AS [Model Used],
    PM.ProcessingTimeSec AS [Response Time],
    PM.TotalTokens,
    RT.RatingValue AS [User Rating]
FROM dbo.Prompts AS P
LEFT JOIN dbo.Prompt_Categories AS PC
    ON P.CategoryID = PC.CategoryID
LEFT JOIN dbo.AI_Models AS M
    ON P.ModelID = M.ModelID
LEFT JOIN dbo.Responses AS R
    ON P.PromptID = R.PromptID
LEFT JOIN dbo.Performance_Metrics AS PM
    ON R.ResponseID = PM.ResponseID
LEFT JOIN dbo.Ratings AS RT
    ON R.ResponseID = RT.ResponseID;


-- Verify the View

SELECT *
FROM vw_PromptAnalytics;

--=======================================================

-- View 4 – Category Statistics

CREATE VIEW vw_CategoryStatistics AS

SELECT
    PC.CategoryName,
    COUNT(DISTINCT P.PromptID) AS [Total Prompts],
    AVG(RT.RatingValue) AS [Average Rating],
    AVG(PM.LatencyMS) AS [Average Latency]
FROM dbo.Prompt_Categories AS PC
LEFT JOIN dbo.Prompts AS P
    ON PC.CategoryID = P.CategoryID
LEFT JOIN dbo.Responses AS R
    ON P.PromptID = R.PromptID
LEFT JOIN dbo.Performance_Metrics AS PM
    ON R.ResponseID = PM.ResponseID
LEFT JOIN dbo.Ratings AS RT
    ON R.ResponseID = RT.ResponseID
GROUP BY
    PC.CategoryName;


-- Verify the View

SELECT *
FROM vw_CategoryStatistics;

--=======================================================

-- View 5 – Session Details

CREATE VIEW vw_SessionDetails AS

SELECT
    S.SessionID,
    U.UserName,
    S.SessionStart AS [Login Time],
    S.SessionEnd AS [Logout Time],
    DATEDIFF
    (
        MINUTE,
        S.SessionStart,
        S.SessionEnd
    ) AS [Session Duration in Mins],
    S.DeviceType AS [Device Used]
FROM dbo.Sessions AS S
LEFT JOIN dbo.Users AS U
    ON S.UserID = U.UserID;


-- Verify the View

SELECT *
FROM vw_SessionDetails;

--=======================================================

-- View 6 – Top Rated Responses

CREATE VIEW vw_TopRatedResponses AS

SELECT
    R.ResponseID,
    M.ModelName,
    P.PromptText,
    RT.RatingValue AS Rating,
    RT.Feedback
FROM dbo.Responses AS R
LEFT JOIN dbo.Prompts AS P
    ON R.PromptID = P.PromptID
LEFT JOIN dbo.AI_Models AS M
    ON P.ModelID = M.ModelID
LEFT JOIN dbo.Ratings AS RT
    ON R.ResponseID = RT.ResponseID
WHERE RT.RatingValue IN (4, 5);


-- Verify the View

SELECT *
FROM vw_TopRatedResponses;
