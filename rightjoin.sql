SELECT d.[Surname], d.[Name] AS [DoctorName], e.[Name] AS [ExaminationName]
FROM [Hospital].[dbo].[Doctors] AS d
RIGHT JOIN [Hospital].[dbo].[DoctorsExaminations] AS de ON d.[ID] = de.[DoctorId]
RIGHT JOIN [Hospital].[dbo].[Examinations] AS e ON de.[ExaminationId] = e.[id];
