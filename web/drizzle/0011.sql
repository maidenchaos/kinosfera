ALTER TABLE guests ADD COLUMN member TEXT;
--> statement-breakpoint
ALTER TABLE speakers ADD COLUMN member TEXT;
--> statement-breakpoint
ALTER TABLE messages ADD COLUMN member TEXT;
--> statement-breakpoint
CREATE TABLE room_mutes (room TEXT, member TEXT, PRIMARY KEY(room,member));
--> statement-breakpoint
CREATE TABLE former_guests (room TEXT, member TEXT, PRIMARY KEY(room,member));
--> statement-breakpoint
UPDATE messages SET member='u:'||author WHERE author IS NOT NULL;
