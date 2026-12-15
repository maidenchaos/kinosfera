CREATE TABLE listings (room TEXT PRIMARY KEY, owner TEXT NOT NULL, refreshed INTEGER NOT NULL);
--> statement-breakpoint
CREATE INDEX visible ON listings(refreshed);
