ALTER TABLE guests ADD COLUMN chat_after INTEGER NOT NULL DEFAULT 0;
ALTER TABLE guests ADD COLUMN admission TEXT;
UPDATE room_links SET expires=expires-85800000;
DELETE FROM room_links WHERE expires<=strftime('%s','now')*1000;
DELETE FROM invitations WHERE sent<=strftime('%s','now')*1000-600000;
