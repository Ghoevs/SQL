SELECT [Name] AS [EntityName]
FROM [Hospital].[dbo].[Departments]
UNION
SELECT [Name]
FROM [Hospital].[dbo].[Examinations];

SELECT [Surname] AS [EntityName]
FROM [Hospital].[dbo].[Doctors]
UNION ALL
SELECT [Name]
FROM [Hospital].[dbo].[Sponsors];
