SELECT [ID], [Surname], [Name], [Salary], [Premium]
FROM [Hospital].[dbo].[Doctors] AS d1
WHERE [Salary] > (SELECT AVG([Salary]) FROM [Hospital].[dbo].[Doctors])
AND [Premium] > ANY (
    SELECT [Premium]
    FROM [Hospital].[dbo].[Doctors] AS d2
    WHERE d2.[Salary] < 30000
);