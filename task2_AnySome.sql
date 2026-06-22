SELECT [ID], [Surname], [Name], [Salary], [Premium]
FROM [Hospital].[dbo].[Doctors]
WHERE [Premium] > ANY (
    SELECT [Premium]
    FROM [Hospital].[dbo].[Doctors]
    WHERE [ID] IN (SELECT [DoctorId] FROM [Hospital].[dbo].[DoctorsExaminations] WHERE [WardId] = 1)
);


SELECT [ID], [Surname], [Name], [Salary]
FROM [Hospital].[dbo].[Doctors]
WHERE [Salary] = SOME (
    SELECT [Salary]
    FROM [Hospital].[dbo].[Doctors]
    WHERE [Surname] = 'Ivanov'
);