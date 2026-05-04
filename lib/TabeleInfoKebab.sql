CREATE TABLE kebabs (
    id TEXT PRIMARY KEY,
    name TEXT NOT NULL,
    rating REAL,
    student_discount INTEGER,
    lat REAL,
    lng REAL,
    menu TEXT
);
INSERT INTO kebabs (id, name, rating, student_discount, lat, lng, menu) VALUES
