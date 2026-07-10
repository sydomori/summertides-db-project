#Create all tables

PRAGMA foreign_keys = ON;

#atendees TABLE

CREATE TABLE attendees (
    attendee_id     INTEGER PRIMARY KEY AUTOINCREMENT,
    first_name      TEXT NOT NULL,
    last_name       TEXT NOT NULL,
    email           TEXT NOT NULL UNIQUE,
    phone           TEXT,
    age             INTEGER CHECK (age >= 18 AND age <= 35),
    city            TEXT NOT NULL,
    date_registered TEXT NOT NULL DEFAULT (date('now')) 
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

CREATE TABLE tickets (
    ticket_id       INTEGER PRIMARY KEY AUTOINCREMENT,
    attendee_id     INTEGER NOT NULL,
    ticket_type     TEXT NOT NULL CHECK (ticket_type IN ('Regular', 'VIP', 'Backstage')),
    price           REAL NOT NULL CHECK (price >= 0),
    purchase_date   TEXT NOT NULL DEFAULT (date('now')),
    festival_day    TEXT NOT NULL,
    FOREIGN KEY (attendee_id) REFERENCES attendees (attendee_id)
        ON DELETE CASCADE
);

CREATE TABLE vendors (
    vendor_id       INTEGER PRIMARY KEY AUTOINCREMENT,
    name            TEXT NOT NULL,
    category        TEXT NOT NULL,
    rating          REAL CHECK (rating >= 0 AND rating <= 5)
);

CREATE TABLE sales (
    sale_id         INTEGER PRIMARY KEY AUTOINCREMENT,
    vendor_id       INTEGER NOT NULL,
    attendee_id     INTEGER NOT NULL,
    amount          REAL NOT NULL CHECK (amount > 0),
    sale_date       TEXT NOT NULL DEFAULT (date('now')),
    FOREIGN KEY (vendor_id) REFERENCES vendors (vendor_id)
        ON DELETE CASCADE,
    FOREIGN KEY (attendee_id) REFERENCES attendees (attendee_id)
        ON DELETE CASCADE
);

CREATE TABLE sponsors (
    sponsor_id            INTEGER PRIMARY KEY AUTOINCREMENT,
    name                  TEXT NOT NULL UNIQUE,
    contribution_amount   REAL NOT NULL CHECK (contribution_amount >= 0)
);

CREATE TABLE stage_sponsors (
    stage_id        INTEGER NOT NULL,
    sponsor_id      INTEGER NOT NULL,
    PRIMARY KEY (stage_id, sponsor_id),
    FOREIGN KEY (stage_id) REFERENCES stages (stage_id)
        ON DELETE CASCADE,
    FOREIGN KEY (sponsor_id) REFERENCES sponsors (sponsor_id)
        ON DELETE CASCADE
);