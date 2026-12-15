ALTER TABLE guests ADD COLUMN isHost INTEGER NOT NULL DEFAULT 0;
--> statement-breakpoint
ALTER TABLE messages ADD COLUMN isHost INTEGER NOT NULL DEFAULT 0;
--> statement-breakpoint
ALTER TABLE speakers ADD COLUMN isHost INTEGER NOT NULL DEFAULT 0;
--> statement-breakpoint
UPDATE messages SET isHost=1 WHERE author IS NOT NULL AND EXISTS (SELECT 1 FROM hosts WHERE hosts.room=messages.room AND hosts.username=messages.author);
