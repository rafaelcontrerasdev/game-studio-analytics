# Game Studio Analytics

A PostgreSQL database project that analyzes player activity, game popularity, session duration, and engagement patterns.

## Project Purpose

This project simulates a small game studio analytics database. It stores players, games, and play sessions, then uses SQL queries to answer questions about player behavior and game performance.

## Database Tables

### players

Stores player information.

- `player_id`
- `username`
- `created_at`

### games

Stores information about games.

- `game_id`
- `title`
- `genre`
- `release_year`

### play_sessions

Connects players to games and records session activity.

- `session_id`
- `player_id`
- `game_id`
- `started_at`
- `ended_at`

## SQL Skills Demonstrated

- Table creation
- Primary keys
- Foreign keys
- Constraints
- `JOIN`
- `COUNT`
- `SUM`
- `AVG`
- `GROUP BY`
- `HAVING`
- `ORDER BY`
- Timestamp calculations
- SQL views

## Example Questions Answered

- Which players have the most total playtime?
- Which games have the most sessions?
- What is the average session length for each game?
- Which genres receive the most playtime?
- Which players have played for more than two hours?

## Files

- `schema.sql` — creates the database tables
- `analysis.sql` — contains the analytics queries
- `README.md` — project documentation

## Technologies

- PostgreSQL
- SQL
- VS Code
- Git/GitHub

## Future Improvements

- Add more players and games
- Track game scores and outcomes
- Add daily and monthly analytics
- Create charts or a dashboard
- Connect the database to a Python or web application