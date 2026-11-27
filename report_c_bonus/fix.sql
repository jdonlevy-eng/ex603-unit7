
-- Same as report a, do not add if already added
CREATE INDEX idx_plays_user_played ON plays (user_id, played_at) include (track_id);

-- No change in query
SELECT p.played_at, s.title
FROM   plays p
JOIN   songs s ON s.song_id = p.track_id
WHERE  p.user_id = 1
ORDER  BY p.played_at DESC
LIMIT  50;