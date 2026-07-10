#Create all tables

PRAGMA foreign_keys = ON

#atendees TABLE

CREATE TABLE attendees (
    attendee_id     INTEGER PRIMARY KEY AUTOINCREMENT,
    first_name      TEXT NOT NULL,
    last_name       TEXT NOT NULL,
    email           TEXT NOT NULL UNIQUE,
    phone           TEXT,
    age             INTEGER CHECK (age >= 18 AND age <= 35),
    city            TEXT NOT NULL,
    date_registered TEXT NOT NULL DEFAULT (date("now")) 
);

CREATE TABLE artists (
    artist_id       INTEGER PRIMARY KEY AUTOINCREMENT,
    name            TEXT NOT NULL,
    genre           TEXT NOT NULL,
    country         TEXT NOT NULL
);

CREATE TABLE stages (
    stage_id        INTEGER PRIMARY KEY AUTOINCREMENT,
    name            TEXT NOT NULL UNIQUE,
    capacity        INTEGER NOT NULL CHECK (capacity > 0)
);

CREATE TABLE performances (
    performance_id    INTEGER PRIMARY KEY AUTOINCREMENT,
    artist_id         INTEGER NOT NULL,
    stage_id          INTEGER NOT NULL,
    performance_date  TEXT NOT NULL,
    start_time        TEXT NOT NULL,
    end_time          TEXT NOT NULL,
    FOREIGN KEY (artist_id) REFERENCES artists (artist_id)
        ON DELETE CASCADE,
    FOREIGN KEY (stage_id) REFERENCES stages (stage_id)
        ON DELETE CASCADE,
    CHECK (end_time > start_time)
);