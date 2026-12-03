-- Game Studio Analytics
-- Stores players, games, and individual play sessions.

-- One row per player.
CREATE TABLE players (
    player_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

-- One row per game.
CREATE TABLE games (
    game_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    genre VARCHAR(50),
    release_year INTEGER,
    CHECK (release_year IS NULL OR release_year BETWEEN 1950 AND 2100)
);

-- One row per session; each session belongs to one player and one game.
CREATE TABLE play_sessions (
    session_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    player_id INTEGER NOT NULL REFERENCES players(player_id),
    game_id INTEGER NOT NULL REFERENCES games(game_id),
    started_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    ended_at TIMESTAMP,
    CHECK (ended_at IS NULL OR ended_at >= started_at)
);