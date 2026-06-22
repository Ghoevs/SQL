SELECT [ID], [Surname], [Name]
FROM [Hospital].[dbo].[Doctors] AS d
WHERE EXISTS (
    SELECT 1
    FROM [Hospital].[dbo].[DoctorsExaminations] AS de
    WHERE de.[DoctorId] = d.[ID]
);



SELECT [ID], [Name], [Building]
FROM [Hospital].[dbo].[Departments] AS dep
WHERE EXISTS (
    SELECT 1
    FROM [Hospital].[dbo].[Wards] AS w
    WHERE w.[DepartmentId] = dep.[ID] AND w.[Places] > 1
);