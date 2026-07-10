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