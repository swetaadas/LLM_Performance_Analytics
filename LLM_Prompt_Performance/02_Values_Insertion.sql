/*==============================================================================
    FILE NAME   : 02_Values_Insertion.sql
    PROJECT     : LLM Prompt Performance Analytics
    AUTHOR      : Sweta Das (MCA Graduate)

    DESCRIPTION
    ----------------------------------------------------------------------------
    This script populates the LLM Prompt Performance Analytics database with
    sample data after the database schema has been created.

    The script inserts data into all project tables while maintaining the
    correct order to satisfy primary key and foreign key relationships.

    The data includes:
    • Users
    • AI Models
    • Prompt Categories
    • Sessions
    • Prompts
    • Responses
    • Performance Metrics
    • Ratings
    • Tags
    • Prompt-Tag Mappings

    Purpose:
    To create a realistic dataset for testing SQL queries, performing data
    analysis, and demonstrating database operations throughout the project.
==============================================================================*/



SET IDENTITY_INSERT Users ON;
GO
INSERT INTO Users (UserID, UserName, Email, UserRole, JoinDate) VALUES
    (1, 'juhi_reddy1', 'juhi.reddy1@mail.com', 'Student', '2025-03-12'),
    (2, 'yash_kapoor2', 'yash.kapoor2@mail.com', 'Student', '2025-01-27'),
    (3, 'naveen_pillai3', 'naveen.pillai3@mail.com', 'Student', '2025-04-19'),
    (4, 'neha_sharma4', 'neha.sharma4@mail.com', 'Student', '2025-03-01'),
    (5, 'kritika_agarwal5', 'kritika.agarwal5@mail.com', 'Student', '2025-02-20'),
    (6, 'amit_pillai6', 'amit.pillai6@mail.com', 'Student', '2025-04-25'),
    (7, 'tarun_mehta7', 'tarun.mehta7@mail.com', 'Developer', '2025-01-02'),
    (8, 'kirti_iyer8', 'kirti.iyer8@mail.com', 'Researcher', '2025-03-29'),
    (9, 'aryan_nair9', 'aryan.nair9@mail.com', 'Student', '2025-03-28'),
    (10, 'rohit_gupta10', 'rohit.gupta10@mail.com', 'Student', '2025-04-02');
GO
INSERT INTO Users (UserID, UserName, Email, UserRole, JoinDate) VALUES
    (11, 'kavya_agarwal11', 'kavya.agarwal11@mail.com', 'Student', '2025-01-12'),
    (12, 'diya_bhatt12', 'diya.bhatt12@mail.com', 'Student', '2025-04-07'),
    (13, 'priya_pillai13', 'priya.pillai13@mail.com', 'Student', '2025-04-03'),
    (14, 'aisha_singh14', 'aisha.singh14@mail.com', 'Developer', '2025-01-12'),
    (15, 'preeti_kapoor15', 'preeti.kapoor15@mail.com', 'Developer', '2025-01-21'),
    (16, 'tanya_reddy16', 'tanya.reddy16@mail.com', 'Student', '2025-04-27'),
    (17, 'juhi_bose17', 'juhi.bose17@mail.com', 'Student', '2025-04-01'),
    (18, 'kabir_mehta18', 'kabir.mehta18@mail.com', 'Developer', '2025-01-19'),
    (19, 'bhavna_iyer19', 'bhavna.iyer19@mail.com', 'Student', '2025-03-04'),
    (20, 'aditi_bhatt20', 'aditi.bhatt20@mail.com', 'Student', '2025-05-23');
GO
INSERT INTO Users (UserID, UserName, Email, UserRole, JoinDate) VALUES
    (21, 'tanya_chatterjee21', 'tanya.chatterjee21@mail.com', 'Developer', '2025-01-15'),
    (22, 'tanya_verma22', 'tanya.verma22@mail.com', 'Developer', '2025-04-13'),
    (23, 'aryan_gupta23', 'aryan.gupta23@mail.com', 'Student', '2025-05-26'),
    (24, 'amit_chatterjee24', 'amit.chatterjee24@mail.com', 'Student', '2025-05-08'),
    (25, 'varun_bhatt25', 'varun.bhatt25@mail.com', 'Student', '2025-02-05'),
    (26, 'yash_pillai26', 'yash.pillai26@mail.com', 'Student', '2025-05-30'),
    (27, 'harsh_das27', 'harsh.das27@mail.com', 'Student', '2025-02-26'),
    (28, 'vikram_kulkarni28', 'vikram.kulkarni28@mail.com', 'Student', '2025-01-13'),
    (29, 'ananya_nair29', 'ananya.nair29@mail.com', 'Researcher', '2025-04-19'),
    (30, 'bhavna_gupta30', 'bhavna.gupta30@mail.com', 'Student', '2025-04-30');
GO
INSERT INTO Users (UserID, UserName, Email, UserRole, JoinDate) VALUES
    (31, 'rajat_mehta31', 'rajat.mehta31@mail.com', 'Admin', '2025-01-03'),
    (32, 'naveen_reddy32', 'naveen.reddy32@mail.com', 'Researcher', '2025-05-18'),
    (33, 'kirti_mehta33', 'kirti.mehta33@mail.com', 'Developer', '2025-03-29'),
    (34, 'ananya_joshi34', 'ananya.joshi34@mail.com', 'Student', '2025-04-27'),
    (35, 'riya_mehta35', 'riya.mehta35@mail.com', 'Admin', '2025-02-15'),
    (36, 'kritika_reddy36', 'kritika.reddy36@mail.com', 'Developer', '2025-03-18'),
    (37, 'juhi_kulkarni37', 'juhi.kulkarni37@mail.com', 'Researcher', '2025-02-09'),
    (38, 'siddharth_iyer38', 'siddharth.iyer38@mail.com', 'Student', '2025-05-16'),
    (39, 'riya_agarwal39', 'riya.agarwal39@mail.com', 'Student', '2025-01-05'),
    (40, 'ananya_bose40', 'ananya.bose40@mail.com', 'Developer', '2025-03-20');
GO
INSERT INTO Users (UserID, UserName, Email, UserRole, JoinDate) VALUES
    (41, 'yash_verma41', 'yash.verma41@mail.com', 'Student', '2025-05-26'),
    (42, 'priya_gupta42', 'priya.gupta42@mail.com', 'Developer', '2025-01-18'),
    (43, 'kirti_pillai43', 'kirti.pillai43@mail.com', 'Developer', '2025-02-02'),
    (44, 'preeti_rana44', 'preeti.rana44@mail.com', 'Developer', '2025-02-12'),
    (45, 'meera_kulkarni45', 'meera.kulkarni45@mail.com', 'Developer', '2025-04-19'),
    (46, 'kabir_pillai46', 'kabir.pillai46@mail.com', 'Developer', '2025-02-21'),
    (47, 'amit_joshi47', 'amit.joshi47@mail.com', 'Student', '2025-04-06'),
    (48, 'nisha_kulkarni48', 'nisha.kulkarni48@mail.com', 'Student', '2025-03-05'),
    (49, 'tanya_gupta49', 'tanya.gupta49@mail.com', 'Student', '2025-05-31'),
    (50, 'gaurav_kapoor50', 'gaurav.kapoor50@mail.com', 'Researcher', '2025-01-02');
GO
SET IDENTITY_INSERT Users OFF;
GO

-- ---------------------------------------------------------
-- Insert data into AI_Models (8 rows)
-- ---------------------------------------------------------
SET IDENTITY_INSERT AI_Models ON;
GO
INSERT INTO AI_Models (ModelID, ModelName, Provider, CostPer1KTokens, MaxContextTokens) VALUES
    (1, 'GPT-4.1', 'OpenAI', 0.03, 128000),
    (2, 'GPT-4o', 'OpenAI', 0.025, 128000),
    (3, 'Claude Sonnet 4', 'Anthropic', 0.028, 200000),
    (4, 'Gemini 2.5 Pro', 'Google', 0.027, 1000000),
    (5, 'Llama 4', 'Meta', 0.009, 128000),
    (6, 'DeepSeek V3', 'DeepSeek', 0.007, 64000),
    (7, 'Claude Haiku 4.5', 'Anthropic', 0.004, 200000),
    (8, 'GPT-4o Mini', 'OpenAI', 0.0015, 128000);
GO
SET IDENTITY_INSERT AI_Models OFF;
GO

-- ---------------------------------------------------------
-- Insert data into Prompt_Categories (8 rows)
-- ---------------------------------------------------------
SET IDENTITY_INSERT Prompt_Categories ON;
GO
INSERT INTO Prompt_Categories (CategoryID, CategoryName) VALUES
    (1, 'SQL'),
    (2, 'Python'),
    (3, 'Machine Learning'),
    (4, 'Data Analysis'),
    (5, 'Prompt Engineering'),
    (6, 'DevOps'),
    (7, 'Docker'),
    (8, 'System Design');
GO
SET IDENTITY_INSERT Prompt_Categories OFF;
GO

-- ---------------------------------------------------------
-- Insert data into Sessions (69 rows)
-- ---------------------------------------------------------
SET IDENTITY_INSERT Sessions ON;
GO
INSERT INTO Sessions (SessionID, UserID, SessionStart, SessionEnd, DeviceType) VALUES
    (1, 1, '2025-07-11 07:14:00', '2025-07-11 07:28:00', 'Laptop'),
    (2, 2, '2025-06-05 15:15:00', '2025-06-05 15:42:00', 'Tablet'),
    (3, 2, '2025-06-14 15:08:00', '2025-06-14 16:04:00', 'Tablet'),
    (4, 3, '2025-07-01 19:26:00', '2025-07-01 19:48:00', 'Laptop'),
    (5, 4, '2025-06-28 12:27:00', '2025-06-28 13:03:00', 'Tablet'),
    (6, 5, '2025-06-07 07:25:00', '2025-06-07 08:21:00', 'Desktop'),
    (7, 6, '2025-06-16 10:12:00', '2025-06-16 10:56:00', 'Tablet'),
    (8, 7, '2025-06-28 09:17:00', '2025-06-28 09:56:00', 'Mobile'),
    (9, 8, '2025-06-29 19:55:00', '2025-06-29 20:40:00', 'Laptop'),
    (10, 9, '2025-07-05 20:00:00', '2025-07-05 20:15:00', 'Mobile');
GO
INSERT INTO Sessions (SessionID, UserID, SessionStart, SessionEnd, DeviceType) VALUES
    (11, 10, '2025-06-27 14:30:00', '2025-06-27 14:53:00', 'Tablet'),
    (12, 11, '2025-06-11 13:00:00', '2025-06-11 13:34:00', 'Desktop'),
    (13, 12, '2025-06-19 13:44:00', '2025-06-19 14:40:00', 'Tablet'),
    (14, 12, '2025-06-10 10:18:00', '2025-06-10 10:41:00', 'Laptop'),
    (15, 13, '2025-06-21 07:03:00', '2025-06-21 07:50:00', 'Tablet'),
    (16, 14, '2025-06-04 15:05:00', '2025-06-04 15:26:00', 'Laptop'),
    (17, 15, '2025-06-16 13:07:00', '2025-06-16 13:53:00', 'Mobile'),
    (18, 16, '2025-07-10 08:26:00', '2025-07-10 09:18:00', 'Desktop'),
    (19, 17, '2025-06-14 17:45:00', '2025-06-14 18:15:00', 'Mobile'),
    (20, 17, '2025-06-17 13:08:00', '2025-06-17 14:00:00', 'Desktop');
GO
INSERT INTO Sessions (SessionID, UserID, SessionStart, SessionEnd, DeviceType) VALUES
    (21, 18, '2025-06-21 19:59:00', '2025-06-21 20:13:00', 'Laptop'),
    (22, 18, '2025-06-30 16:36:00', '2025-06-30 16:52:00', 'Laptop'),
    (23, 19, '2025-07-03 11:08:00', '2025-07-03 11:40:00', 'Laptop'),
    (24, 20, '2025-06-24 11:10:00', '2025-06-24 11:48:00', 'Desktop'),
    (25, 21, '2025-07-06 11:59:00', '2025-07-06 12:51:00', 'Laptop'),
    (26, 22, '2025-06-17 08:56:00', '2025-06-17 09:12:00', 'Mobile'),
    (27, 23, '2025-06-19 16:13:00', '2025-06-19 17:08:00', 'Desktop'),
    (28, 23, '2025-06-14 17:40:00', '2025-06-14 18:06:00', 'Tablet'),
    (29, 24, '2025-06-04 08:40:00', '2025-06-04 09:17:00', 'Desktop'),
    (30, 24, '2025-06-03 07:21:00', '2025-06-03 08:20:00', 'Mobile');
GO
INSERT INTO Sessions (SessionID, UserID, SessionStart, SessionEnd, DeviceType) VALUES
    (31, 25, '2025-06-11 18:28:00', '2025-06-11 19:13:00', 'Tablet'),
    (32, 25, '2025-07-06 07:07:00', '2025-07-06 07:21:00', 'Mobile'),
    (33, 26, '2025-06-24 16:35:00', '2025-06-24 16:54:00', 'Tablet'),
    (34, 27, '2025-06-03 11:23:00', '2025-06-03 12:23:00', 'Laptop'),
    (35, 28, '2025-06-14 17:15:00', '2025-06-14 18:07:00', 'Laptop'),
    (36, 28, '2025-06-23 19:35:00', '2025-06-23 20:11:00', 'Mobile'),
    (37, 29, '2025-06-11 19:51:00', '2025-06-11 20:12:00', 'Tablet'),
    (38, 30, '2025-06-12 18:59:00', '2025-06-12 19:30:00', 'Tablet'),
    (39, 31, '2025-06-18 09:50:00', '2025-06-18 10:44:00', 'Laptop'),
    (40, 32, '2025-06-03 20:30:00', '2025-06-03 20:54:00', 'Mobile');
GO
INSERT INTO Sessions (SessionID, UserID, SessionStart, SessionEnd, DeviceType) VALUES
    (41, 32, '2025-06-30 12:19:00', '2025-06-30 13:19:00', 'Mobile'),
    (42, 33, '2025-06-02 17:12:00', '2025-06-02 17:47:00', 'Desktop'),
    (43, 34, '2025-06-05 19:17:00', '2025-06-05 19:49:00', 'Tablet'),
    (44, 34, '2025-07-05 12:01:00', '2025-07-05 12:18:00', 'Desktop'),
    (45, 35, '2025-07-08 11:02:00', '2025-07-08 11:18:00', 'Tablet'),
    (46, 36, '2025-06-21 13:38:00', '2025-06-21 14:20:00', 'Laptop'),
    (47, 36, '2025-06-25 16:12:00', '2025-06-25 16:38:00', 'Laptop'),
    (48, 37, '2025-06-01 15:59:00', '2025-06-01 16:43:00', 'Mobile'),
    (49, 37, '2025-06-24 13:04:00', '2025-06-24 13:56:00', 'Desktop'),
    (50, 38, '2025-06-08 18:57:00', '2025-06-08 19:26:00', 'Desktop');
GO
INSERT INTO Sessions (SessionID, UserID, SessionStart, SessionEnd, DeviceType) VALUES
    (51, 38, '2025-06-27 12:25:00', '2025-06-27 13:19:00', 'Desktop'),
    (52, 39, '2025-06-13 13:42:00', '2025-06-13 14:16:00', 'Mobile'),
    (53, 40, '2025-06-26 15:53:00', '2025-06-26 16:03:00', 'Desktop'),
    (54, 40, '2025-06-19 10:27:00', '2025-06-19 11:27:00', 'Desktop'),
    (55, 41, '2025-06-29 14:43:00', '2025-06-29 15:06:00', 'Tablet'),
    (56, 41, '2025-06-11 17:05:00', '2025-06-11 17:33:00', 'Desktop'),
    (57, 42, '2025-06-16 17:19:00', '2025-06-16 17:43:00', 'Mobile'),
    (58, 43, '2025-06-02 07:15:00', '2025-06-02 07:55:00', 'Laptop'),
    (59, 44, '2025-06-27 17:36:00', '2025-06-27 17:58:00', 'Tablet'),
    (60, 44, '2025-07-02 13:15:00', '2025-07-02 13:34:00', 'Laptop');
GO
INSERT INTO Sessions (SessionID, UserID, SessionStart, SessionEnd, DeviceType) VALUES
    (61, 45, '2025-06-28 10:11:00', '2025-06-28 11:05:00', 'Tablet'),
    (62, 46, '2025-07-06 10:58:00', '2025-07-06 11:15:00', 'Tablet'),
    (63, 47, '2025-06-30 17:33:00', '2025-06-30 18:18:00', 'Desktop'),
    (64, 48, '2025-07-10 20:46:00', '2025-07-10 21:28:00', 'Tablet'),
    (65, 48, '2025-07-06 14:57:00', '2025-07-06 15:17:00', 'Tablet'),
    (66, 49, '2025-06-17 19:15:00', '2025-06-17 20:05:00', 'Desktop'),
    (67, 49, '2025-07-04 14:40:00', '2025-07-04 15:05:00', 'Desktop'),
    (68, 50, '2025-06-05 18:18:00', '2025-06-05 18:43:00', 'Desktop'),
    (69, 50, '2025-06-22 12:57:00', '2025-06-22 13:41:00', 'Laptop');
GO
SET IDENTITY_INSERT Sessions OFF;
GO

-- ---------------------------------------------------------
-- Insert data into Prompts (70 rows)
-- ---------------------------------------------------------
SET IDENTITY_INSERT Prompts ON;
GO
INSERT INTO Prompts (PromptID, SessionID, UserID, ModelID, CategoryID, PromptText, CreatedAt) VALUES
    (1, 11, 10, 7, 7, 'Create a Docker Compose file', '2025-06-10 18:13:00'),
    (2, 34, 27, 6, 4, 'Summarize this research paper', '2025-07-05 14:26:00'),
    (3, 16, 14, 7, 2, 'Optimize this Python code', '2025-07-08 18:01:00'),
    (4, 67, 49, 8, 3, 'Explain vector embeddings', '2025-06-01 12:19:00'),
    (5, 32, 25, 4, 8, 'Design a REST API rate limiter', '2025-07-02 10:17:00'),
    (6, 40, 32, 7, 3, 'Explain gradient descent', '2025-06-22 17:43:00'),
    (7, 33, 26, 8, 3, 'Explain confusion matrix and F1 score', '2025-06-09 16:34:00'),
    (8, 33, 26, 2, 1, 'Explain SQL JOINs', '2025-06-28 09:55:00'),
    (9, 13, 12, 5, 6, 'Write a Kubernetes deployment YAML', '2025-06-25 12:13:00'),
    (10, 25, 21, 7, 6, 'Write a Kubernetes deployment YAML', '2025-06-18 19:53:00');
GO
INSERT INTO Prompts (PromptID, SessionID, UserID, ModelID, CategoryID, PromptText, CreatedAt) VALUES
    (11, 19, 17, 8, 3, 'Explain gradient descent', '2025-06-02 18:34:00'),
    (12, 27, 23, 2, 2, 'Optimize this Python code', '2025-06-03 19:01:00'),
    (13, 15, 13, 3, 8, 'Build a REST API', '2025-06-16 09:30:00'),
    (14, 9, 8, 8, 1, 'Explain window functions in SQL', '2025-06-17 19:23:00'),
    (15, 52, 39, 3, 1, 'Write a MongoDB aggregation query', '2025-06-20 08:37:00'),
    (16, 24, 20, 7, 1, 'Explain SQL JOINs', '2025-06-13 08:37:00'),
    (17, 55, 41, 2, 5, 'Write a few-shot prompt example', '2025-06-20 20:43:00'),
    (18, 9, 8, 6, 3, 'Explain overfitting and underfitting', '2025-07-05 13:42:00'),
    (19, 6, 5, 1, 2, 'Debug this Python function', '2025-06-27 20:31:00'),
    (20, 36, 28, 8, 3, 'Explain Random Forest', '2025-06-10 13:11:00');
GO
INSERT INTO Prompts (PromptID, SessionID, UserID, ModelID, CategoryID, PromptText, CreatedAt) VALUES
    (21, 44, 34, 8, 7, 'Explain Docker vs Virtual Machines', '2025-06-30 13:52:00'),
    (22, 51, 38, 6, 7, 'Explain Docker vs Virtual Machines', '2025-06-16 20:59:00'),
    (23, 22, 18, 4, 4, 'Summarize this research paper', '2025-06-30 16:39:00'),
    (24, 32, 25, 1, 1, 'Explain window functions in SQL', '2025-07-02 20:20:00'),
    (25, 40, 32, 6, 1, 'Write a MongoDB aggregation query', '2025-06-17 12:17:00'),
    (26, 52, 39, 1, 1, 'Compare SQL vs NoSQL databases', '2025-07-04 10:05:00'),
    (27, 63, 47, 8, 8, 'Build a REST API', '2025-07-06 19:15:00'),
    (28, 39, 31, 8, 5, 'Write a few-shot prompt example', '2025-06-02 08:18:00'),
    (29, 33, 26, 5, 8, 'Build a REST API', '2025-07-08 12:30:00'),
    (30, 44, 34, 7, 5, 'Explain prompt chaining techniques', '2025-07-06 12:22:00');
GO
INSERT INTO Prompts (PromptID, SessionID, UserID, ModelID, CategoryID, PromptText, CreatedAt) VALUES
    (31, 38, 30, 5, 5, 'Write a few-shot prompt example', '2025-06-17 10:07:00'),
    (32, 15, 13, 2, 7, 'Explain Docker vs Virtual Machines', '2025-07-05 19:44:00'),
    (33, 15, 13, 8, 1, 'Write a MongoDB aggregation query', '2025-06-18 18:37:00'),
    (34, 44, 34, 2, 8, 'Design a REST API rate limiter', '2025-06-13 11:14:00'),
    (35, 14, 12, 1, 2, 'Debug this Python function', '2025-07-05 09:17:00'),
    (36, 5, 4, 3, 2, 'Optimize this Python code', '2025-07-11 20:48:00'),
    (37, 8, 7, 5, 8, 'Explain the CAP theorem', '2025-07-01 14:28:00'),
    (38, 13, 12, 5, 1, 'Explain database normalization', '2025-07-01 08:52:00'),
    (39, 33, 26, 2, 4, 'Summarize this research paper', '2025-07-07 17:43:00'),
    (40, 11, 10, 5, 2, 'Optimize this Python code', '2025-06-06 10:07:00');
GO
INSERT INTO Prompts (PromptID, SessionID, UserID, ModelID, CategoryID, PromptText, CreatedAt) VALUES
    (41, 67, 49, 4, 5, 'Explain prompt chaining techniques', '2025-07-04 13:28:00'),
    (42, 37, 29, 7, 5, 'Explain chain-of-thought prompting', '2025-06-20 16:39:00'),
    (43, 53, 40, 4, 2, 'Optimize this Python code', '2025-07-11 10:16:00'),
    (44, 7, 6, 4, 1, 'Explain window functions in SQL', '2025-06-12 15:04:00'),
    (45, 1, 1, 8, 1, 'Write a MongoDB aggregation query', '2025-07-09 14:18:00'),
    (46, 17, 15, 5, 2, 'Optimize this Python code', '2025-06-30 08:43:00'),
    (47, 19, 17, 7, 8, 'Build a REST API', '2025-06-08 15:14:00'),
    (48, 11, 10, 3, 4, 'Perform exploratory data analysis on a dataset', '2025-06-05 07:10:00'),
    (49, 24, 20, 8, 3, 'Explain confusion matrix and F1 score', '2025-06-08 14:44:00'),
    (50, 61, 45, 5, 7, 'Write a Dockerfile for a Node.js app', '2025-07-03 15:31:00');
GO
INSERT INTO Prompts (PromptID, SessionID, UserID, ModelID, CategoryID, PromptText, CreatedAt) VALUES
    (51, 7, 6, 7, 6, 'Write a Kubernetes deployment YAML', '2025-06-21 16:16:00'),
    (52, 7, 6, 1, 1, 'Explain SQL JOINs', '2025-06-18 16:02:00'),
    (53, 66, 49, 8, 8, 'Design a REST API rate limiter', '2025-07-04 17:28:00'),
    (54, 21, 18, 7, 5, 'Explain chain-of-thought prompting', '2025-07-11 20:31:00'),
    (55, 39, 31, 7, 4, 'Summarize this research paper', '2025-06-22 12:42:00'),
    (56, 12, 11, 7, 3, 'Explain Random Forest', '2025-07-02 11:42:00'),
    (57, 66, 49, 8, 8, 'Design a scalable microservices architecture', '2025-06-06 12:16:00'),
    (58, 9, 8, 1, 1, 'Explain database normalization', '2025-07-05 14:26:00'),
    (59, 15, 13, 8, 2, 'Optimize this Python code', '2025-07-11 14:48:00'),
    (60, 16, 14, 3, 2, 'Optimize this Python code', '2025-06-19 14:56:00');
GO
INSERT INTO Prompts (PromptID, SessionID, UserID, ModelID, CategoryID, PromptText, CreatedAt) VALUES
    (61, 40, 32, 1, 5, 'Write a few-shot prompt example', '2025-07-11 16:51:00'),
    (62, 62, 46, 5, 8, 'Build a REST API', '2025-07-06 07:35:00'),
    (63, 7, 6, 2, 3, 'Explain gradient descent', '2025-06-30 08:41:00'),
    (64, 11, 10, 5, 2, 'Write a Python script for data cleaning', '2025-07-03 18:17:00'),
    (65, 39, 31, 4, 3, 'Explain gradient descent', '2025-06-30 15:09:00'),
    (66, 15, 13, 2, 8, 'Design a scalable microservices architecture', '2025-06-18 19:50:00'),
    (67, 34, 27, 5, 3, 'Explain vector embeddings', '2025-06-01 11:46:00'),
    (68, 51, 38, 3, 7, 'Write a Dockerfile for a Node.js app', '2025-06-29 15:30:00'),
    (69, 26, 22, 8, 2, 'Debug this Python function', '2025-06-21 20:12:00'),
    (70, 18, 16, 4, 5, 'Write a few-shot prompt example', '2025-06-27 07:20:00');
GO
SET IDENTITY_INSERT Prompts OFF;
GO

-- ---------------------------------------------------------
-- Insert data into Responses (70 rows)
-- ---------------------------------------------------------
SET IDENTITY_INSERT Responses ON;
GO
INSERT INTO Responses (ResponseID, PromptID, ResponseText, GeneratedAt) VALUES
    (1, 1, 'Here is a detailed explanation: convolutional networks excel at spatial data like images while recurrent networks handle sequences. This approach follows standard best practices for the given task.', '2025-06-10 18:13:07'),
    (2, 2, 'Here is a detailed explanation: a REST API structure using Express.js with CRUD routes for create, read, update and delete. This approach follows standard best practices for the given task.', '2025-07-05 14:26:05'),
    (3, 3, 'Here is a detailed explanation: an ensemble learning method that builds multiple decision trees and merges their outputs for better accuracy. This approach follows standard best practices for the given task.', '2025-07-08 18:01:05'),
    (4, 4, 'Here is a detailed explanation: combine rows from two or more tables based on a related column, using INNER, LEFT, RIGHT, or FULL JOIN types. This approach follows standard best practices for the given task.', '2025-06-01 12:19:03'),
    (5, 5, 'Here is a detailed explanation: a Dockerfile that installs dependencies, copies source files, and runs the Node.js server. This approach follows standard best practices for the given task.', '2025-07-02 10:17:06'),
    (6, 6, 'Here is a detailed explanation: reduces dimensionality by projecting data onto principal components that capture maximum variance. This approach follows standard best practices for the given task.', '2025-06-22 17:43:08'),
    (7, 7, 'Here is a detailed explanation: list comprehensions and built-in functions can reduce loop overhead and improve readability. This approach follows standard best practices for the given task.', '2025-06-09 16:34:08'),
    (8, 8, 'Here is a detailed explanation: convolutional networks excel at spatial data like images while recurrent networks handle sequences. This approach follows standard best practices for the given task.', '2025-06-28 09:55:02'),
    (9, 9, 'Here is a detailed explanation: a Dockerfile that installs dependencies, copies source files, and runs the Node.js server. This approach follows standard best practices for the given task.', '2025-06-25 12:13:05'),
    (10, 10, 'Here is a detailed explanation: combine rows from two or more tables based on a related column, using INNER, LEFT, RIGHT, or FULL JOIN types. This approach follows standard best practices for the given task.', '2025-06-18 19:53:07');
GO
INSERT INTO Responses (ResponseID, PromptID, ResponseText, GeneratedAt) VALUES
    (11, 11, 'Here is a detailed explanation: an ensemble learning method that builds multiple decision trees and merges their outputs for better accuracy. This approach follows standard best practices for the given task.', '2025-06-02 18:34:05'),
    (12, 12, 'Here is a detailed explanation: an ensemble learning method that builds multiple decision trees and merges their outputs for better accuracy. This approach follows standard best practices for the given task.', '2025-06-03 19:01:02'),
    (13, 13, 'Here is a detailed explanation: convolutional networks excel at spatial data like images while recurrent networks handle sequences. This approach follows standard best practices for the given task.', '2025-06-16 09:30:08'),
    (14, 14, 'Here is a detailed explanation: a docker-compose.yml file with two services, web and db, linked through a shared network. This approach follows standard best practices for the given task.', '2025-06-17 19:23:04'),
    (15, 15, 'Here is a detailed explanation: splitting a monolith into independently deployable services improves scalability and fault isolation. This approach follows standard best practices for the given task.', '2025-06-20 08:37:07'),
    (16, 16, 'Here is a detailed explanation: a REST API structure using Express.js with CRUD routes for create, read, update and delete. This approach follows standard best practices for the given task.', '2025-06-13 08:37:07'),
    (17, 17, 'Here is a detailed explanation: list comprehensions and built-in functions can reduce loop overhead and improve readability. This approach follows standard best practices for the given task.', '2025-06-20 20:43:08'),
    (18, 18, 'Here is a detailed explanation: reduces dimensionality by projecting data onto principal components that capture maximum variance. This approach follows standard best practices for the given task.', '2025-07-05 13:42:08'),
    (19, 19, 'Here is a detailed explanation: a Dockerfile that installs dependencies, copies source files, and runs the Node.js server. This approach follows standard best practices for the given task.', '2025-06-27 20:31:05'),
    (20, 20, 'Here is a detailed explanation: reduces dimensionality by projecting data onto principal components that capture maximum variance. This approach follows standard best practices for the given task.', '2025-06-10 13:11:07');
GO
INSERT INTO Responses (ResponseID, PromptID, ResponseText, GeneratedAt) VALUES
    (21, 21, 'Here is a detailed explanation: convolutional networks excel at spatial data like images while recurrent networks handle sequences. This approach follows standard best practices for the given task.', '2025-06-30 13:52:08'),
    (22, 22, 'Here is a detailed explanation: a Dockerfile that installs dependencies, copies source files, and runs the Node.js server. This approach follows standard best practices for the given task.', '2025-06-16 20:59:02'),
    (23, 23, 'Here is a detailed explanation: splitting a monolith into independently deployable services improves scalability and fault isolation. This approach follows standard best practices for the given task.', '2025-06-30 16:39:02'),
    (24, 24, 'Here is a detailed explanation: grouping numeric variables into bins and visualizing distributions helps reveal patterns and outliers. This approach follows standard best practices for the given task.', '2025-07-02 20:20:07'),
    (25, 25, 'Here is a detailed explanation: a docker-compose.yml file with two services, web and db, linked through a shared network. This approach follows standard best practices for the given task.', '2025-06-17 12:17:03'),
    (26, 26, 'Here is a detailed explanation: list comprehensions and built-in functions can reduce loop overhead and improve readability. This approach follows standard best practices for the given task.', '2025-07-04 10:05:05'),
    (27, 27, 'Here is a detailed explanation: list comprehensions and built-in functions can reduce loop overhead and improve readability. This approach follows standard best practices for the given task.', '2025-07-06 19:15:08'),
    (28, 28, 'Here is a detailed explanation: list comprehensions and built-in functions can reduce loop overhead and improve readability. This approach follows standard best practices for the given task.', '2025-06-02 08:18:05'),
    (29, 29, 'Here is a detailed explanation: an ensemble learning method that builds multiple decision trees and merges their outputs for better accuracy. This approach follows standard best practices for the given task.', '2025-07-08 12:30:07'),
    (30, 30, 'Here is a detailed explanation: a docker-compose.yml file with two services, web and db, linked through a shared network. This approach follows standard best practices for the given task.', '2025-07-06 12:22:02');
GO
INSERT INTO Responses (ResponseID, PromptID, ResponseText, GeneratedAt) VALUES
    (31, 31, 'Here is a detailed explanation: combine rows from two or more tables based on a related column, using INNER, LEFT, RIGHT, or FULL JOIN types. This approach follows standard best practices for the given task.', '2025-06-17 10:07:04'),
    (32, 32, 'Here is a detailed explanation: combine rows from two or more tables based on a related column, using INNER, LEFT, RIGHT, or FULL JOIN types. This approach follows standard best practices for the given task.', '2025-07-05 19:44:04'),
    (33, 33, 'Here is a detailed explanation: reduces dimensionality by projecting data onto principal components that capture maximum variance. This approach follows standard best practices for the given task.', '2025-06-18 18:37:04'),
    (34, 34, 'Here is a detailed explanation: a REST API structure using Express.js with CRUD routes for create, read, update and delete. This approach follows standard best practices for the given task.', '2025-06-13 11:14:03'),
    (35, 35, 'Here is a detailed explanation: grouping numeric variables into bins and visualizing distributions helps reveal patterns and outliers. This approach follows standard best practices for the given task.', '2025-07-05 09:17:06'),
    (36, 36, 'Here is a detailed explanation: a REST API structure using Express.js with CRUD routes for create, read, update and delete. This approach follows standard best practices for the given task.', '2025-07-11 20:48:06'),
    (37, 37, 'Here is a detailed explanation: an ensemble learning method that builds multiple decision trees and merges their outputs for better accuracy. This approach follows standard best practices for the given task.', '2025-07-01 14:28:03'),
    (38, 38, 'Here is a detailed explanation: an ensemble learning method that builds multiple decision trees and merges their outputs for better accuracy. This approach follows standard best practices for the given task.', '2025-07-01 08:52:02'),
    (39, 39, 'Here is a detailed explanation: splitting a monolith into independently deployable services improves scalability and fault isolation. This approach follows standard best practices for the given task.', '2025-07-07 17:43:08'),
    (40, 40, 'Here is a detailed explanation: a REST API structure using Express.js with CRUD routes for create, read, update and delete. This approach follows standard best practices for the given task.', '2025-06-06 10:07:06');
GO
INSERT INTO Responses (ResponseID, PromptID, ResponseText, GeneratedAt) VALUES
    (41, 41, 'Here is a detailed explanation: grouping numeric variables into bins and visualizing distributions helps reveal patterns and outliers. This approach follows standard best practices for the given task.', '2025-07-04 13:28:05'),
    (42, 42, 'Here is a detailed explanation: splitting a monolith into independently deployable services improves scalability and fault isolation. This approach follows standard best practices for the given task.', '2025-06-20 16:39:03'),
    (43, 43, 'Here is a detailed explanation: grouping numeric variables into bins and visualizing distributions helps reveal patterns and outliers. This approach follows standard best practices for the given task.', '2025-07-11 10:16:05'),
    (44, 44, 'Here is a detailed explanation: a docker-compose.yml file with two services, web and db, linked through a shared network. This approach follows standard best practices for the given task.', '2025-06-12 15:04:05'),
    (45, 45, 'Here is a detailed explanation: a docker-compose.yml file with two services, web and db, linked through a shared network. This approach follows standard best practices for the given task.', '2025-07-09 14:18:07'),
    (46, 46, 'Here is a detailed explanation: combine rows from two or more tables based on a related column, using INNER, LEFT, RIGHT, or FULL JOIN types. This approach follows standard best practices for the given task.', '2025-06-30 08:43:08'),
    (47, 47, 'Here is a detailed explanation: convolutional networks excel at spatial data like images while recurrent networks handle sequences. This approach follows standard best practices for the given task.', '2025-06-08 15:14:04'),
    (48, 48, 'Here is a detailed explanation: a Dockerfile that installs dependencies, copies source files, and runs the Node.js server. This approach follows standard best practices for the given task.', '2025-06-05 07:10:03'),
    (49, 49, 'Here is a detailed explanation: list comprehensions and built-in functions can reduce loop overhead and improve readability. This approach follows standard best practices for the given task.', '2025-06-08 14:44:05'),
    (50, 50, 'Here is a detailed explanation: reduces dimensionality by projecting data onto principal components that capture maximum variance. This approach follows standard best practices for the given task.', '2025-07-03 15:31:06');
GO
INSERT INTO Responses (ResponseID, PromptID, ResponseText, GeneratedAt) VALUES
    (51, 51, 'Here is a detailed explanation: a docker-compose.yml file with two services, web and db, linked through a shared network. This approach follows standard best practices for the given task.', '2025-06-21 16:16:07'),
    (52, 52, 'Here is a detailed explanation: a REST API structure using Express.js with CRUD routes for create, read, update and delete. This approach follows standard best practices for the given task.', '2025-06-18 16:02:07'),
    (53, 53, 'Here is a detailed explanation: a docker-compose.yml file with two services, web and db, linked through a shared network. This approach follows standard best practices for the given task.', '2025-07-04 17:28:05'),
    (54, 54, 'Here is a detailed explanation: a docker-compose.yml file with two services, web and db, linked through a shared network. This approach follows standard best practices for the given task.', '2025-07-11 20:31:03'),
    (55, 55, 'Here is a detailed explanation: a REST API structure using Express.js with CRUD routes for create, read, update and delete. This approach follows standard best practices for the given task.', '2025-06-22 12:42:08'),
    (56, 56, 'Here is a detailed explanation: convolutional networks excel at spatial data like images while recurrent networks handle sequences. This approach follows standard best practices for the given task.', '2025-07-02 11:42:02'),
    (57, 57, 'Here is a detailed explanation: grouping numeric variables into bins and visualizing distributions helps reveal patterns and outliers. This approach follows standard best practices for the given task.', '2025-06-06 12:16:05'),
    (58, 58, 'Here is a detailed explanation: splitting a monolith into independently deployable services improves scalability and fault isolation. This approach follows standard best practices for the given task.', '2025-07-05 14:26:04'),
    (59, 59, 'Here is a detailed explanation: splitting a monolith into independently deployable services improves scalability and fault isolation. This approach follows standard best practices for the given task.', '2025-07-11 14:48:04'),
    (60, 60, 'Here is a detailed explanation: a docker-compose.yml file with two services, web and db, linked through a shared network. This approach follows standard best practices for the given task.', '2025-06-19 14:56:02');
GO
INSERT INTO Responses (ResponseID, PromptID, ResponseText, GeneratedAt) VALUES
    (61, 61, 'Here is a detailed explanation: a REST API structure using Express.js with CRUD routes for create, read, update and delete. This approach follows standard best practices for the given task.', '2025-07-11 16:51:04'),
    (62, 62, 'Here is a detailed explanation: combine rows from two or more tables based on a related column, using INNER, LEFT, RIGHT, or FULL JOIN types. This approach follows standard best practices for the given task.', '2025-07-06 07:35:06'),
    (63, 63, 'Here is a detailed explanation: combine rows from two or more tables based on a related column, using INNER, LEFT, RIGHT, or FULL JOIN types. This approach follows standard best practices for the given task.', '2025-06-30 08:41:06'),
    (64, 64, 'Here is a detailed explanation: convolutional networks excel at spatial data like images while recurrent networks handle sequences. This approach follows standard best practices for the given task.', '2025-07-03 18:17:08'),
    (65, 65, 'Here is a detailed explanation: a docker-compose.yml file with two services, web and db, linked through a shared network. This approach follows standard best practices for the given task.', '2025-06-30 15:09:08'),
    (66, 66, 'Here is a detailed explanation: grouping numeric variables into bins and visualizing distributions helps reveal patterns and outliers. This approach follows standard best practices for the given task.', '2025-06-18 19:50:06'),
    (67, 67, 'Here is a detailed explanation: reduces dimensionality by projecting data onto principal components that capture maximum variance. This approach follows standard best practices for the given task.', '2025-06-01 11:46:03'),
    (68, 68, 'Here is a detailed explanation: grouping numeric variables into bins and visualizing distributions helps reveal patterns and outliers. This approach follows standard best practices for the given task.', '2025-06-29 15:30:06'),
    (69, 69, 'Here is a detailed explanation: a docker-compose.yml file with two services, web and db, linked through a shared network. This approach follows standard best practices for the given task.', '2025-06-21 20:12:07'),
    (70, 70, 'Here is a detailed explanation: an ensemble learning method that builds multiple decision trees and merges their outputs for better accuracy. This approach follows standard best practices for the given task.', '2025-06-27 07:20:07');
GO
SET IDENTITY_INSERT Responses OFF;
GO

-- ---------------------------------------------------------
-- Insert data into Performance_Metrics (70 rows)
-- ---------------------------------------------------------
SET IDENTITY_INSERT Performance_Metrics ON;
GO
INSERT INTO Performance_Metrics (MetricID, ResponseID, LatencyMs, InputTokens, OutputTokens, TotalTokens, EstimatedCost, ProcessingTimeSec) VALUES
    (1, 1, 1332, 119, 170, 289, 0.0004, 1.08),
    (2, 2, 884, 393, 217, 610, 0.0055, 1.82),
    (3, 3, 1111, 445, 239, 684, 0.0192, 2.97),
    (4, 4, 1727, 394, 421, 815, 0.0073, 3.08),
    (5, 5, 1304, 283, 396, 679, 0.0048, 3.01),
    (6, 6, 988, 499, 188, 687, 0.0185, 3.15),
    (7, 7, 1449, 426, 435, 861, 0.0215, 2.98),
    (8, 8, 1798, 34, 285, 319, 0.008, 2.14),
    (9, 9, 1480, 288, 449, 737, 0.0052, 1.27),
    (10, 10, 751, 259, 391, 650, 0.0046, 3.29);
GO
INSERT INTO Performance_Metrics (MetricID, ResponseID, LatencyMs, InputTokens, OutputTokens, TotalTokens, EstimatedCost, ProcessingTimeSec) VALUES
    (11, 11, 2001, 246, 182, 428, 0.0006, 3.27),
    (12, 12, 938, 329, 359, 688, 0.0193, 1.11),
    (13, 13, 1708, 58, 305, 363, 0.0091, 1.24),
    (14, 14, 1495, 570, 219, 789, 0.0012, 1.93),
    (15, 15, 1902, 573, 364, 937, 0.0262, 3.21),
    (16, 16, 1960, 121, 400, 521, 0.0021, 3.35),
    (17, 17, 2113, 306, 166, 472, 0.0033, 1.54),
    (18, 18, 1442, 475, 270, 745, 0.0186, 3.45),
    (19, 19, 2020, 396, 428, 824, 0.0058, 1.15),
    (20, 20, 950, 302, 247, 549, 0.0008, 1.23);
GO
INSERT INTO Performance_Metrics (MetricID, ResponseID, LatencyMs, InputTokens, OutputTokens, TotalTokens, EstimatedCost, ProcessingTimeSec) VALUES
    (21, 21, 803, 237, 160, 397, 0.0028, 1.61),
    (22, 22, 1120, 148, 439, 587, 0.0147, 3.07),
    (23, 23, 1900, 587, 256, 843, 0.0228, 3.03),
    (24, 24, 1002, 258, 318, 576, 0.0173, 1.69),
    (25, 25, 1806, 168, 216, 384, 0.0035, 3.0),
    (26, 26, 969, 132, 163, 295, 0.0088, 1.9),
    (27, 27, 732, 263, 315, 578, 0.0162, 1.66),
    (28, 28, 1777, 149, 365, 514, 0.0129, 2.86),
    (29, 29, 1441, 507, 379, 886, 0.0222, 2.13),
    (30, 30, 2189, 246, 172, 418, 0.0038, 2.15);
GO
INSERT INTO Performance_Metrics (MetricID, ResponseID, LatencyMs, InputTokens, OutputTokens, TotalTokens, EstimatedCost, ProcessingTimeSec) VALUES
    (31, 31, 1680, 51, 181, 232, 0.0009, 2.07),
    (32, 32, 2158, 130, 401, 531, 0.0008, 1.18),
    (33, 33, 1945, 102, 314, 416, 0.0116, 1.16),
    (34, 34, 1823, 301, 449, 750, 0.0053, 1.95),
    (35, 35, 1629, 563, 300, 863, 0.0035, 1.25),
    (36, 36, 2176, 137, 432, 569, 0.0154, 2.08),
    (37, 37, 1394, 253, 361, 614, 0.0009, 2.0),
    (38, 38, 1574, 117, 310, 427, 0.003, 2.66),
    (39, 39, 2106, 403, 228, 631, 0.0009, 1.17),
    (40, 40, 1584, 107, 197, 304, 0.0076, 2.86);
GO
INSERT INTO Performance_Metrics (MetricID, ResponseID, LatencyMs, InputTokens, OutputTokens, TotalTokens, EstimatedCost, ProcessingTimeSec) VALUES
    (41, 41, 1839, 401, 216, 617, 0.0185, 2.47),
    (42, 42, 1375, 595, 437, 1032, 0.0258, 2.03),
    (43, 43, 1289, 453, 176, 629, 0.0057, 1.88),
    (44, 44, 1016, 539, 258, 797, 0.0012, 1.56),
    (45, 45, 1839, 130, 329, 459, 0.0032, 1.29),
    (46, 46, 1163, 305, 443, 748, 0.003, 3.11),
    (47, 47, 1947, 590, 163, 753, 0.0068, 1.07),
    (48, 48, 1395, 299, 308, 607, 0.0042, 1.02),
    (49, 49, 2046, 166, 439, 605, 0.0024, 1.17),
    (50, 50, 1786, 51, 196, 247, 0.0067, 1.94);
GO
INSERT INTO Performance_Metrics (MetricID, ResponseID, LatencyMs, InputTokens, OutputTokens, TotalTokens, EstimatedCost, ProcessingTimeSec) VALUES
    (51, 51, 1022, 484, 324, 808, 0.0057, 1.78),
    (52, 52, 1921, 352, 440, 792, 0.0198, 3.21),
    (53, 53, 1965, 179, 230, 409, 0.0123, 2.68),
    (54, 54, 2055, 298, 376, 674, 0.0027, 2.21),
    (55, 55, 1259, 472, 362, 834, 0.0225, 2.89),
    (56, 56, 1580, 136, 326, 462, 0.0116, 1.71),
    (57, 57, 2066, 518, 419, 937, 0.0084, 1.11),
    (58, 58, 715, 424, 178, 602, 0.0163, 1.75),
    (59, 59, 1223, 236, 220, 456, 0.0041, 1.82),
    (60, 60, 1581, 27, 404, 431, 0.0121, 1.32);
GO
INSERT INTO Performance_Metrics (MetricID, ResponseID, LatencyMs, InputTokens, OutputTokens, TotalTokens, EstimatedCost, ProcessingTimeSec) VALUES
    (61, 61, 1724, 565, 267, 832, 0.0058, 1.18),
    (62, 62, 738, 63, 373, 436, 0.0007, 3.3),
    (63, 63, 1579, 340, 444, 784, 0.0031, 2.77),
    (64, 64, 935, 447, 298, 745, 0.003, 1.05),
    (65, 65, 1965, 352, 237, 589, 0.0009, 3.08),
    (66, 66, 1594, 390, 195, 585, 0.0146, 1.61),
    (67, 67, 861, 430, 418, 848, 0.0034, 3.18),
    (68, 68, 1382, 367, 263, 630, 0.0176, 1.19),
    (69, 69, 1744, 136, 421, 557, 0.015, 3.26),
    (70, 70, 2189, 377, 329, 706, 0.0198, 1.59);
GO
SET IDENTITY_INSERT Performance_Metrics OFF;
GO

-- ---------------------------------------------------------
-- Insert data into Ratings (70 rows)
-- ---------------------------------------------------------
SET IDENTITY_INSERT Ratings ON;
GO
INSERT INTO Ratings (RatingID, ResponseID, UserID, RatingValue, Feedback, RatedAt) VALUES
    (1, 1, 10, 5, 'Excellent', '2025-06-10 18:16:07'),
    (2, 2, 27, 3, 'Helpful', '2025-07-05 14:29:05'),
    (3, 3, 14, 3, 'Incorrect', '2025-07-08 18:09:05'),
    (4, 4, 49, 4, 'Needs Improvement', '2025-06-01 12:29:03'),
    (5, 5, 25, 4, 'Helpful', '2025-07-02 10:23:06'),
    (6, 6, 32, 4, 'Excellent', '2025-06-22 17:51:08'),
    (7, 7, 26, 4, 'Helpful', '2025-06-09 16:39:08'),
    (8, 8, 26, 4, 'Helpful', '2025-06-28 10:04:02'),
    (9, 9, 12, 5, 'Excellent', '2025-06-25 12:21:05'),
    (10, 10, 21, 5, 'Excellent', '2025-06-18 19:58:07');
GO
INSERT INTO Ratings (RatingID, ResponseID, UserID, RatingValue, Feedback, RatedAt) VALUES
    (11, 11, 17, 4, 'Excellent', '2025-06-02 18:44:05'),
    (12, 12, 23, 5, 'Helpful', '2025-06-03 19:09:02'),
    (13, 13, 13, 3, 'Helpful', '2025-06-16 09:38:08'),
    (14, 14, 8, 2, 'Incorrect', '2025-06-17 19:29:04'),
    (15, 15, 39, 4, 'Helpful', '2025-06-20 08:38:07'),
    (16, 16, 20, 4, 'Helpful', '2025-06-13 08:39:07'),
    (17, 17, 41, 4, 'Helpful', '2025-06-20 20:44:08'),
    (18, 18, 8, 5, 'Excellent', '2025-07-05 13:50:08'),
    (19, 19, 5, 4, 'Helpful', '2025-06-27 20:37:05'),
    (20, 20, 28, 4, 'Helpful', '2025-06-10 13:18:07');
GO
INSERT INTO Ratings (RatingID, ResponseID, UserID, RatingValue, Feedback, RatedAt) VALUES
    (21, 21, 34, 4, 'Helpful', '2025-06-30 14:02:08'),
    (22, 22, 38, 5, 'Excellent', '2025-06-16 21:01:02'),
    (23, 23, 18, 5, 'Excellent', '2025-06-30 16:44:02'),
    (24, 24, 25, 5, 'Excellent', '2025-07-02 20:26:07'),
    (25, 25, 32, 5, 'Excellent', '2025-06-17 12:23:03'),
    (26, 26, 39, 5, 'Excellent', '2025-07-04 10:08:05'),
    (27, 27, 47, 3, 'Helpful', '2025-07-06 19:20:08'),
    (28, 28, 31, 4, 'Helpful', '2025-06-02 08:21:05'),
    (29, 29, 26, 3, 'Helpful', '2025-07-08 12:37:07'),
    (30, 30, 34, 3, 'Helpful', '2025-07-06 12:28:02');
GO
INSERT INTO Ratings (RatingID, ResponseID, UserID, RatingValue, Feedback, RatedAt) VALUES
    (31, 31, 30, 5, 'Excellent', '2025-06-17 10:13:04'),
    (32, 32, 13, 3, 'Incorrect', '2025-07-05 19:48:04'),
    (33, 33, 13, 5, 'Excellent', '2025-06-18 18:40:04'),
    (34, 34, 34, 4, 'Excellent', '2025-06-13 11:23:03'),
    (35, 35, 12, 2, 'Needs Improvement', '2025-07-05 09:23:06'),
    (36, 36, 4, 3, 'Needs Improvement', '2025-07-11 20:58:06'),
    (37, 37, 7, 4, 'Helpful', '2025-07-01 14:31:03'),
    (38, 38, 12, 3, 'Needs Improvement', '2025-07-01 09:00:02'),
    (39, 39, 26, 5, 'Excellent', '2025-07-07 17:47:08'),
    (40, 40, 10, 2, 'Incorrect', '2025-06-06 10:15:06');
GO
INSERT INTO Ratings (RatingID, ResponseID, UserID, RatingValue, Feedback, RatedAt) VALUES
    (41, 41, 49, 5, 'Excellent', '2025-07-04 13:33:05'),
    (42, 42, 29, 3, 'Incorrect', '2025-06-20 16:43:03'),
    (43, 43, 40, 5, 'Helpful', '2025-07-11 10:24:05'),
    (44, 44, 6, 4, 'Needs Improvement', '2025-06-12 15:13:05'),
    (45, 45, 1, 4, 'Helpful', '2025-07-09 14:22:07'),
    (46, 46, 15, 3, 'Needs Improvement', '2025-06-30 08:48:08'),
    (47, 47, 17, 5, 'Excellent', '2025-06-08 15:20:04'),
    (48, 48, 10, 3, 'Helpful', '2025-06-05 07:19:03'),
    (49, 49, 20, 3, 'Needs Improvement', '2025-06-08 14:46:05'),
    (50, 50, 45, 3, 'Needs Improvement', '2025-07-03 15:39:06');
GO
INSERT INTO Ratings (RatingID, ResponseID, UserID, RatingValue, Feedback, RatedAt) VALUES
    (51, 51, 6, 2, 'Incorrect', '2025-06-21 16:23:07'),
    (52, 52, 6, 5, 'Excellent', '2025-06-18 16:10:07'),
    (53, 53, 49, 2, 'Needs Improvement', '2025-07-04 17:35:05'),
    (54, 54, 18, 5, 'Excellent', '2025-07-11 20:35:03'),
    (55, 55, 31, 3, 'Helpful', '2025-06-22 12:48:08'),
    (56, 56, 11, 5, 'Excellent', '2025-07-02 11:44:02'),
    (57, 57, 49, 3, 'Needs Improvement', '2025-06-06 12:19:05'),
    (58, 58, 8, 5, 'Excellent', '2025-07-05 14:34:04'),
    (59, 59, 13, 4, 'Helpful', '2025-07-11 14:56:04'),
    (60, 60, 14, 3, 'Helpful', '2025-06-19 14:58:02');
GO
INSERT INTO Ratings (RatingID, ResponseID, UserID, RatingValue, Feedback, RatedAt) VALUES
    (61, 61, 32, 5, 'Excellent', '2025-07-11 16:54:04'),
    (62, 62, 46, 5, 'Helpful', '2025-07-06 07:37:06'),
    (63, 63, 6, 3, 'Needs Improvement', '2025-06-30 08:46:06'),
    (64, 64, 10, 5, 'Excellent', '2025-07-03 18:24:08'),
    (65, 65, 31, 5, 'Helpful', '2025-06-30 15:11:08'),
    (66, 66, 13, 5, 'Excellent', '2025-06-18 20:00:06'),
    (67, 67, 27, 4, 'Helpful', '2025-06-01 11:49:03'),
    (68, 68, 38, 4, 'Excellent', '2025-06-29 15:40:06'),
    (69, 69, 22, 5, 'Helpful', '2025-06-21 20:15:07'),
    (70, 70, 16, 3, 'Helpful', '2025-06-27 07:29:07');
GO
SET IDENTITY_INSERT Ratings OFF;
GO

-- ---------------------------------------------------------
-- Insert data into Tags (10 rows)
-- ---------------------------------------------------------
SET IDENTITY_INSERT Tags ON;
GO
INSERT INTO Tags (TagID, TagName) VALUES
    (1, 'beginner'),
    (2, 'advanced'),
    (3, 'code-generation'),
    (4, 'explanation'),
    (5, 'debugging'),
    (6, 'optimization'),
    (7, 'conceptual'),
    (8, 'hands-on'),
    (9, 'interview-prep'),
    (10, 'best-practices');
GO
SET IDENTITY_INSERT Tags OFF;
GO

-- ---------------------------------------------------------
-- Insert data into Prompt_Tags (148 rows)
-- ---------------------------------------------------------
INSERT INTO Prompt_Tags (PromptID, TagID) VALUES
    (1, 2),
    (1, 9),
    (2, 9),
    (2, 10),
    (2, 1),
    (3, 8),
    (3, 1),
    (4, 7),
    (4, 6),
    (4, 5);
GO
INSERT INTO Prompt_Tags (PromptID, TagID) VALUES
    (5, 1),
    (5, 6),
    (5, 2),
    (6, 4),
    (6, 2),
    (7, 6),
    (7, 3),
    (7, 1),
    (8, 9),
    (8, 6);
GO
INSERT INTO Prompt_Tags (PromptID, TagID) VALUES
    (9, 3),
    (9, 8),
    (9, 9),
    (10, 3),
    (10, 10),
    (10, 2),
    (11, 8),
    (11, 1),
    (11, 5),
    (12, 1);
GO
INSERT INTO Prompt_Tags (PromptID, TagID) VALUES
    (13, 1),
    (14, 5),
    (14, 9),
    (15, 9),
    (15, 8),
    (16, 1),
    (16, 4),
    (17, 6),
    (17, 1),
    (18, 6);
GO
INSERT INTO Prompt_Tags (PromptID, TagID) VALUES
    (18, 5),
    (18, 2),
    (19, 7),
    (19, 10),
    (20, 8),
    (20, 7),
    (20, 6),
    (21, 8),
    (22, 8),
    (22, 6);
GO
INSERT INTO Prompt_Tags (PromptID, TagID) VALUES
    (22, 5),
    (23, 7),
    (24, 7),
    (25, 3),
    (25, 9),
    (25, 5),
    (26, 2),
    (26, 10),
    (27, 5),
    (27, 10);
GO
INSERT INTO Prompt_Tags (PromptID, TagID) VALUES
    (28, 10),
    (28, 7),
    (29, 8),
    (30, 8),
    (30, 1),
    (31, 6),
    (31, 7),
    (31, 5),
    (32, 1),
    (32, 2);
GO
INSERT INTO Prompt_Tags (PromptID, TagID) VALUES
    (32, 7),
    (33, 9),
    (33, 3),
    (34, 3),
    (35, 8),
    (35, 1),
    (35, 3),
    (36, 4),
    (37, 6),
    (37, 10);
GO
INSERT INTO Prompt_Tags (PromptID, TagID) VALUES
    (37, 7),
    (38, 1),
    (38, 3),
    (38, 8),
    (39, 6),
    (39, 8),
    (40, 10),
    (41, 9),
    (42, 7),
    (42, 6);
GO
INSERT INTO Prompt_Tags (PromptID, TagID) VALUES
    (43, 5),
    (43, 4),
    (43, 2),
    (44, 3),
    (45, 9),
    (45, 7),
    (46, 2),
    (46, 5),
    (46, 9),
    (47, 8);
GO
INSERT INTO Prompt_Tags (PromptID, TagID) VALUES
    (47, 4),
    (47, 5),
    (48, 8),
    (48, 4),
    (48, 2),
    (49, 2),
    (50, 3),
    (50, 8),
    (51, 6),
    (52, 6);
GO
INSERT INTO Prompt_Tags (PromptID, TagID) VALUES
    (52, 2),
    (52, 5),
    (53, 3),
    (53, 10),
    (54, 9),
    (54, 4),
    (55, 4),
    (56, 4),
    (57, 1),
    (57, 6);
GO
INSERT INTO Prompt_Tags (PromptID, TagID) VALUES
    (58, 10),
    (58, 6),
    (58, 8),
    (59, 3),
    (59, 2),
    (59, 9),
    (60, 7),
    (60, 8),
    (61, 7),
    (61, 10);
GO
INSERT INTO Prompt_Tags (PromptID, TagID) VALUES
    (61, 2),
    (62, 6),
    (63, 2),
    (63, 8),
    (63, 9),
    (64, 9),
    (64, 6),
    (64, 3),
    (65, 10),
    (65, 3);
GO
INSERT INTO Prompt_Tags (PromptID, TagID) VALUES
    (65, 9),
    (66, 9),
    (66, 1),
    (67, 9),
    (68, 5),
    (69, 3),
    (70, 4),
    (70, 6);
GO


