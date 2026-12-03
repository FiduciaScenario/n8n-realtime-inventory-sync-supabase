CREATE TABLE hotel_rooms (
  id SERIAL PRIMARY KEY,
  room_type TEXT UNIQUE NOT NULL,
  available_rooms INTEGER NOT NULL
);

INSERT INTO hotel_rooms (room_type, available_rooms) VALUES
  ('STANDARD', 5),
  ('DELUXE', 2),
  ('SUITE', 0);
