-- Every index I am keeping on plays (besides plays_pkey).

-- Reasoning: Serves Reports A and C. user_id is first because both filter it with =, played_at is next because A filters a date range on it and C sorts by it, and track_id is last so the index has every plays column the queries need (index-only scan, no table reads).
CREATE INDEX IF NOT EXISTS idx_plays_user_played_track
    ON plays (user_id, played_at, track_id);

-- Reasoning: Serves Report B. December's plays are scattered across about half the table, so INCLUDE (user_id, play_duration_seconds) lets the query read only the index instead of ~22k table pages (322 ms down to 137 ms); it replaces idx_plays_played_at, so the two don't overlap.
CREATE INDEX IF NOT EXISTS idx_plays_played_at_cover
    ON plays (played_at) INCLUDE (user_id, play_duration_seconds);

-- Dropped: idx_plays_played_at (replaced by idx_plays_played_at_cover, which has the same leading column)
