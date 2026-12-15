ALTER TABLE messages ADD COLUMN author TEXT;
--> statement-breakpoint
ALTER TABLE messages ADD COLUMN gif TEXT;
--> statement-breakpoint
CREATE TABLE chat_files (token TEXT PRIMARY KEY, room TEXT, data TEXT, sent INTEGER);
--> statement-breakpoint
CREATE INDEX file_age ON chat_files(sent);
