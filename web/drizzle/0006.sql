ALTER TABLE speakers ADD COLUMN username TEXT;
--> statement-breakpoint
ALTER TABLE speakers ADD COLUMN volume INTEGER DEFAULT 0;
