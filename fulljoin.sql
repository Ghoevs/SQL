SELECT s.[Name] AS [SponsorName], d.[Amount], d.[Date]
FROM [Hospital].[dbo].[Sponsors] AS s
FULL OUTER JOIN [Hospital].[dbo].[Donations] AS d ON s.[id] = d.[SponsorId];