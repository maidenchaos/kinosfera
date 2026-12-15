ALTER TABLE guests ADD COLUMN presence TEXT;
--> statement-breakpoint
ALTER TABLE speakers ADD COLUMN publicKey TEXT;
--> statement-breakpoint
CREATE TABLE voice_packets (id INTEGER PRIMARY KEY AUTOINCREMENT, room TEXT, sender TEXT, target TEXT, payload TEXT, sent INTEGER);
--> statement-breakpoint
CREATE INDEX packet_queue ON voice_packets(room,target,id);
--> statement-breakpoint
CREATE INDEX packet_expiry ON voice_packets(sent);
--> statement-breakpoint
ALTER TABLE speakers ADD COLUMN viaRelay INTEGER DEFAULT 0;
