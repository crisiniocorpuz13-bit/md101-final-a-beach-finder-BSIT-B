DROP TABLE IF EXISTS beaches;
CREATE TABLE beaches (
  id        INTEGER PRIMARY KEY AUTOINCREMENT,
  name      TEXT NOT NULL,
  town      TEXT NOT NULL,
  fee       TEXT NOT NULL DEFAULT 'To verify',
  map_url   TEXT NOT NULL DEFAULT '',
  image_url TEXT NOT NULL DEFAULT '',
  visited   INTEGER NOT NULL DEFAULT 0
);
INSERT INTO beaches (name, town, fee, map_url) VALUES
  ('Lingayen Beach', 'Lingayen', 'Free', 'https://www.google.com/maps/search/?api=1&query=Lingayen+Beach+Lingayen+Pangasinan'),
  ('Tondaligan Beach', 'Dagupan City', 'To verify', 'https://www.google.com/maps/search/?api=1&query=Tondaligan+Beach+Dagupan+City+Pangasinan'),
  ('San Fabian Beach', 'San Fabian', 'To verify', 'https://www.google.com/maps/search/?api=1&query=San+Fabian+Beach+San+Fabian+Pangasinan'),
  ('Binmaley Beach', 'Binmaley', 'To verify', 'https://www.google.com/maps/search/?api=1&query=Binmaley+Beach+Binmaley+Pangasinan'),
  ('Patar Beach', 'Bolinao', 'Free beach; LGU fees to verify', 'https://www.google.com/maps/search/?api=1&query=Patar+Beach+Bolinao+Pangasinan'),
  ('Tondol Beach', 'Anda', 'To verify', 'https://www.google.com/maps/search/?api=1&query=Tondol+Beach+Anda+Pangasinan'),
  ('Cabongaoan Beach', 'Burgos', 'To verify', 'https://www.google.com/maps/search/?api=1&query=Cabongaoan+Beach+Burgos+Pangasinan'),
  ('Tambobong Beach', 'Dasol', 'To verify', 'https://www.google.com/maps/search/?api=1&query=Tambobong+Beach+Dasol+Pangasinan'),
  ('Colibra Island', 'Dasol', 'To verify', 'https://www.google.com/maps/search/?api=1&query=Colibra+Island+Dasol+Pangasinan'),
  ('Surip Beach', 'Bani', 'Free (verify)', 'https://www.google.com/maps/search/?api=1&query=Surip+Beach+Bani+Pangasinan'),
  ('Masamirey Beach', 'Sual', 'To verify', 'https://www.google.com/maps/search/?api=1&query=Masamirey+Beach+Sual+Pangasinan'),
  ('Sabangan Beach', 'Agno', 'To verify', 'https://www.google.com/maps/search/?api=1&query=Sabangan+Beach+Agno+Pangasinan');
