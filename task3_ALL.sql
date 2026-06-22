SELECT [ID], [Surname], [Name], [Salary]
FROM [Hospital].[dbo].[Doctors]
WHERE [Salary] >= ALL (
    SELECT [Salary]
    FROM [Hospital].[dbo].[Doctors]
);