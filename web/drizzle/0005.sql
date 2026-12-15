CREATE TABLE invitations (room TEXT, recipient TEXT, sender TEXT, sent INTEGER, PRIMARY KEY(room,recipient));
--> statement-breakpoint
CREATE INDEX inbox ON invitations(recipient,sent);
--> statement-breakpoint
CREATE TABLE speakers (room TEXT, peer TEXT, name TEXT, seen INTEGER, muted INTEGER, PRIMARY KEY(room,peer));
--> statement-breakpoint
CREATE TABLE signals (room TEXT, sender TEXT, target TEXT, sdp TEXT, sent INTEGER, PRIMARY KEY(room,sender,target));
--> statement-breakpoint
CREATE INDEX signals_expiry ON signals(sent);
--> statement-breakpoint
CREATE INDEX speaker_expiry ON speakers(seen);
