CREATE TABLE rooms (id TEXT PRIMARY KEY, video TEXT, title TEXT, position REAL, playing INTEGER, changed INTEGER);
--> statement-breakpoint
CREATE TABLE guests (room TEXT, uid TEXT, name TEXT, seen INTEGER, PRIMARY KEY(room,uid));
--> statement-breakpoint
CREATE TABLE messages (id INTEGER PRIMARY KEY AUTOINCREMENT, room TEXT, uid TEXT, name TEXT, body TEXT, sent INTEGER);
--> statement-breakpoint
CREATE INDEX chat ON messages(room,id);
