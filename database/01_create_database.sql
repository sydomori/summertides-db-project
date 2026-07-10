#Initialize the summerTides Festival database
#ensure foreign key constraints are enabled

PRAGMA foreign_keys = ON;

#verify
SELECT name FROM sqlite_master WHERE type = 'table';