-- Report C fix: no new index needed.
-- It reuses idx_plays_user_played_track from Report A:
--   (user_id, played_at, track_id) has every plays column this query needs,
--   and reading it backward returns rows already sorted by played_at DESC.

-- Query (unchanged)
SELECT p.played_at, s.title
FROM   plays p
JOIN   songs s ON s.song_id = p.track_id
WHERE  p.user_id = 1
ORDER  BY p.played_at DESC
LIMIT  50;
