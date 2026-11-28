-- Report A fix: composite index (equality column first, then range, then track_id to cover the query)
CREATE INDEX IF NOT EXISTS idx_plays_user_played_track
    ON plays (user_id, played_at, track_id);
ANALYZE plays;

-- Query (unchanged)
SELECT s.song_id, s.title, COUNT(*) AS play_count
FROM   plays p
JOIN   songs s ON s.song_id = p.track_id
WHERE  p.user_id = 1
  AND  p.played_at >= '2025-01-01'
  AND  p.played_at <  '2026-01-01'
GROUP  BY s.song_id, s.title
ORDER  BY play_count DESC, s.song_id ASC
LIMIT  20;
