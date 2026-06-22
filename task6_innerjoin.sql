SELECT d.[Surname], d.[Name] AS [DoctorName], e.[Name] AS [ExaminationName]
FROM [Hospital].[dbo].[Doctors] AS d
INNER JOIN [Hospital].[dbo].[DoctorsExaminations] AS de ON d.[ID] = de.[DoctorId]
INNER JOIN [Hospital].[dbo].[Examinations] AS e ON de.[ExaminationId] = e.[id];