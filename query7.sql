-- How many artists published at least 10 MPEG tracks?

SELECT ar.Name, COUNT(t.TrackId) AS MPEGTrackCount
FROM artists ar
JOIN albums al ON ar.ArtistId = al.ArtistId
JOIN tracks t ON al.AlbumId = t.AlbumId
JOIN media_types mt ON t.MediaTypeId = mt.MediaTypeId
WHERE mt.Name LIKE "%MPEG%" 
GROUP BY ar.ArtistId, ar.Name
HAVING COUNT(t.TrackId) >= 10;