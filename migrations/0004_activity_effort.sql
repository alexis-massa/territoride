-- Climbs score by effort, not distance: Strava's moving time and Relative Effort (`suffer_score`), when it sends them.
-- Rollback: ALTER TABLE game_activity DROP COLUMN moving_time_s, DROP COLUMN suffer_score;
ALTER TABLE game_activity ADD COLUMN moving_time_s integer, ADD COLUMN suffer_score integer;
