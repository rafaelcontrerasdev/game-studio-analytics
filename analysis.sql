-- Game Studio Analytics
-- Portfolio analysis queries

-- 1. Sessions per player
SELECT
    p.username,
    COUNT(ps.session_id) AS total_sessions
FROM players p
JOIN play_sessions ps
    ON p.player_id = ps.player_id
GROUP BY p.username
ORDER BY total_sessions DESC;


-- 2. Total playtime per game
SELECT
    g.title,
    COUNT(ps.session_id) AS total_sessions,
    ROUND(
        SUM(EXTRACT(EPOCH FROM (ps.ended_at - ps.started_at))) / 3600,
        2
    ) AS total_hours
FROM games g
JOIN play_sessions ps
    ON g.game_id = ps.game_id
GROUP BY g.title
ORDER BY total_hours DESC;


-- 3. Average session length per game
SELECT
    g.title,
    ROUND(
        AVG(EXTRACT(EPOCH FROM (ps.ended_at - ps.started_at))) / 60,
        2
    ) AS average_session_minutes
FROM games g
JOIN play_sessions ps
    ON g.game_id = ps.game_id
GROUP BY g.title
ORDER BY average_session_minutes DESC;


-- 4. Total playtime per player
SELECT
    p.username,
    COUNT(ps.session_id) AS total_sessions,
    ROUND(
        SUM(EXTRACT(EPOCH FROM (ps.ended_at - ps.started_at))) / 3600,
        2
    ) AS total_hours
FROM players p
JOIN play_sessions ps
    ON p.player_id = ps.player_id
GROUP BY p.username
ORDER BY total_hours DESC;


-- 5. Engagement by player and game
SELECT
    p.username,
    g.title,
    COUNT(ps.session_id) AS sessions,
    ROUND(
        SUM(EXTRACT(EPOCH FROM (ps.ended_at - ps.started_at))) / 60,
        2
    ) AS total_minutes
FROM players p
JOIN play_sessions ps
    ON p.player_id = ps.player_id
JOIN games g
    ON ps.game_id = g.game_id
GROUP BY p.username, g.title
ORDER BY total_minutes DESC;


-- 6. Playtime by genre
SELECT
    g.genre,
    COUNT(ps.session_id) AS total_sessions,
    ROUND(
        SUM(EXTRACT(EPOCH FROM (ps.ended_at - ps.started_at))) / 3600,
        2
    ) AS total_hours
FROM games g
JOIN play_sessions ps
    ON g.game_id = ps.game_id
GROUP BY g.genre
ORDER BY total_hours DESC;


-- 7. Players with more than two hours
SELECT
    p.username,
    ROUND(
        SUM(EXTRACT(EPOCH FROM (ps.ended_at - ps.started_at))) / 3600,
        2
    ) AS total_hours
FROM players p
JOIN play_sessions ps
    ON p.player_id = ps.player_id
GROUP BY p.username
HAVING SUM(
    EXTRACT(EPOCH FROM (ps.ended_at - ps.started_at))
) > 7200
ORDER BY total_hours DESC;


-- 8. Reusable game engagement view
SELECT *
FROM game_engagement_summary
ORDER BY total_hours DESC;