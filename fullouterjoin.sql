SELECT dep.[Name] AS [DepartmentName], w.[Name] AS [WardName], w.[Places]
FROM [Hospital].[dbo].[Departments] AS dep
FULL OUTER JOIN [Hospital].[dbo].[Wards] AS w ON dep.[ID] = w.[DepartmentId];
