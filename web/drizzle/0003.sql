CREATE TABLE profiles (username TEXT PRIMARY KEY, name TEXT NOT NULL, salt TEXT, verifier TEXT, google TEXT UNIQUE);
--> statement-breakpoint
CREATE TABLE logins (digest TEXT PRIMARY KEY, username TEXT, expires INTEGER);
--> statement-breakpoint
CREATE TABLE ties (sender TEXT, recipient TEXT, accepted INTEGER DEFAULT 0, CHECK(sender<>recipient));
--> statement-breakpoint
CREATE UNIQUE INDEX pair ON ties(min(sender,recipient),max(sender,recipient));
--> statement-breakpoint
CREATE TABLE hosts (room TEXT PRIMARY KEY, secret TEXT, username TEXT);
--> statement-breakpoint
INSERT INTO hosts(room,secret) SELECT room,owner FROM listings;
--> statement-breakpoint
CREATE TABLE attempts (bucket TEXT PRIMARY KEY, count INTEGER, expires INTEGER);
