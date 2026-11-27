-- Improves report A and C. Composite since we use both in the where clause of A, and user_id first
-- since played_at uses a range. Include track id to make it an index only scan, greatly improving
-- performance. Added benefit of working on report C, since it filters by user_id and joins on track_id
CREATE INDEX idx_plays_user_played ON plays (user_id, played_at) include (track_id);

-- drop previous index of played_at
DROP INDEX IF EXISTS idx_plays_played_at;
--Index played_at to increase filter performance, include play_duration & user_id to make index only scan
CREATE INDEX idx_plays_played_at_user on plays (played_at) INCLUDE (play_duration_seconds,user_id);