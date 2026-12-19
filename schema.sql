CREATE TABLE IF NOT EXISTS items (
 id TEXT PRIMARY KEY,
 receive TEXT NOT NULL,
 condition_name TEXT NOT NULL,
 category TEXT NOT NULL,
 side TEXT NOT NULL,
 slot_index INTEGER NOT NULL,
 name TEXT NOT NULL,
 description TEXT NOT NULL DEFAULT '',
 photo_key TEXT NOT NULL,
 created_at INTEGER NOT NULL,
 UNIQUE(receive, condition_name, category, side, slot_index)
);
CREATE INDEX IF NOT EXISTS idx_items_lookup ON items(receive, condition_name, category, side, slot_index);
CREATE TABLE IF NOT EXISTS qc_points (
 point_no INTEGER PRIMARY KEY CHECK(point_no BETWEEN 1 AND 4),
 description TEXT NOT NULL DEFAULT ''
);
