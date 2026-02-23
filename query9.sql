-- Creative addition: Define a new meaningful query using at least three tables, and some window function. Explain clearly what your query achieves, and what the results mean
-- (lists every album with its artist and number of tracks. ranks from least to most tracks)

SELECT ar.Name AS ArtistName,
	al.Title AS AlbumTitle,
	COUNT(t.TrackId) AS TrackCount,
	RANK() OVER (ORDER BY COUNT(t.TrackId) DESC) AS Rank
FROM artists ar
JOIN albums al ON ar.ArtistId = al.ArtistId
JOIN tracks t ON al.AlbumId = t.AlbumId
GROUP BY ar.Name, al.Title
ORDER BY Rank;