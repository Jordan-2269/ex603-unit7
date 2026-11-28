-- Report B fix, part 1: SARGable rewrite.
-- DATE(p.played_at) BETWEEN ... became a plain range on played_at so the index can be used.
--
-- Report B fix, part 2: covering index that replaces idx_plays_played_at,
-- so the query can run as an index-only scan.
CREATE INDEX IF NOT EXISTS idx_plays_played_at_cover
    ON plays (played_at) INCLUDE (user_id, play_duration_seconds);
DROP INDEX IF EXISTS idx_plays_played_at;
ANALYZE plays;

-- Rewritten query
SELECT a.account_id, a.name,
       ROUND(SUM(p.play_duration_seconds) / 60.0, 1) AS minutes
FROM   accounts a
JOIN   plays p ON p.user_id = a.account_id
WHERE  p.played_at >= '2025-12-01'
  AND  p.played_at <  '2026-01-01'
GROUP  BY a.account_id, a.name
ORDER  BY minutes DESC NULLS LAST, a.account_id ASC
LIMIT  20;
