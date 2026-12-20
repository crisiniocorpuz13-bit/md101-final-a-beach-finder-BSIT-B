
DROP TABLE IF EXISTS beaches;

CREATE TABLE beaches (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    name TEXT NOT NULL,
    town TEXT NOT NULL,
    fee TEXT NOT NULL DEFAULT 'To verify',
    map_url TEXT NOT NULL DEFAULT '',
    image_url TEXT NOT NULL DEFAULT '',
    gallery TEXT NOT NULL DEFAULT '',
    category TEXT NOT NULL DEFAULT 'Town Beach',
    address TEXT NOT NULL DEFAULT '',
    lat REAL NOT NULL DEFAULT 0,
    lng REAL NOT NULL DEFAULT 0,
    rating_total INTEGER NOT NULL DEFAULT 0,
    rating_count INTEGER NOT NULL DEFAULT 0
);

INSERT INTO beaches
(name, town, fee, map_url, category, address)
VALUES
(
    'Lingayen Beach',
    'Lingayen',
    'Free',
    'https://www.google.com/maps/search/?api=1&query=Lingayen+Beach+Lingayen+Pangasinan',
    'Town Beach',
    'Lingayen, Pangasinan'
),
(
    'Tondaligan Beach',
    'Dagupan City',
    'To verify',
    'https://www.google.com/maps/search/?api=1&query=Tondaligan+Beach+Dagupan+Pangasinan',
    'Public Beach',
    'Bonuan Tondaligan, Dagupan City'
),
(
    'San Fabian Beach',
    'San Fabian',
    'To verify',
    'https://www.google.com/maps/search/?api=1&query=San+Fabian+Beach+Pangasinan',
    'Town Beach',
    'San Fabian, Pangasinan'
),
(
    'Binmaley Beach',
    'Binmaley',
    'To verify',
    'https://www.google.com/maps/search/?api=1&query=Binmaley+Beach+Pangasinan',
    'Town Beach',
    'Binmaley, Pangasinan'
),
(
    'Patar Beach',
    'Bolinao',
    'Free beach; LGU fees to verify',
    'https://www.google.com/maps/search/?api=1&query=Patar+Beach+Bolinao+Pangasinan',
    'White Sand Beach',
    'Patar, Bolinao, Pangasinan'
),
(
    'Abrac Beach',
    'Bolinao',
    'To verify',
    'https://www.google.com/maps/search/?api=1&query=Abrac+Beach+Bolinao+Pangasinan',
    'Beach',
    'Bolinao, Pangasinan'
),
(
    'Ilog Malino Beach',
    'Bolinao',
    'To verify',
    'https://www.google.com/maps/search/?api=1&query=Ilog+Malino+Beach+Bolinao+Pangasinan',
    'Beach',
    'Ilog Malino, Bolinao, Pangasinan'
),
(
    'Arnedo Beach',
    'Bolinao',
    'To verify',
    'https://www.google.com/maps/search/?api=1&query=Arnedo+Beach+Bolinao+Pangasinan',
    'Beach',
    'Arnedo, Bolinao, Pangasinan'
),
(
    'Tondol Beach',
    'Anda',
    'To verify',
    'https://www.google.com/maps/search/?api=1&query=Tondol+Beach+Anda+Pangasinan',
    'White Sand Beach',
    'Tondol, Anda, Pangasinan'
),
(
    'Quinaoayan Island',
    'Anda',
    'To verify',
    'https://www.google.com/maps/search/?api=1&query=Quinaoayan+Island+Anda+Pangasinan',
    'Island Beach',
    'Anda, Pangasinan'
),
(
    'Cory Island',
    'Anda',
    'To verify',
    'https://www.google.com/maps/search/?api=1&query=Cory+Island+Anda+Pangasinan',
    'Island Beach',
    'Anda, Pangasinan'
),
(
    'Cabongaoan Beach',
    'Burgos',
    'To verify',
    'https://www.google.com/maps/search/?api=1&query=Cabongaoan+Beach+Burgos+Pangasinan',
    'Beach',
    'Cabongaoan, Burgos, Pangasinan'
),
(
    'Tambobong Beach',
    'Dasol',
    'To verify',
    'https://www.google.com/maps/search/?api=1&query=Tambobong+Beach+Dasol+Pangasinan',
    'Beach',
    'Tambobong, Dasol, Pangasinan'
),
(
    'Colibra Island',
    'Dasol',
    'To verify',
    'https://www.google.com/maps/search/?api=1&query=Colibra+Island+Dasol+Pangasinan',
    'Island Beach',
    'Dasol, Pangasinan'
),
(
    'Balinmanok Beach',
    'Dasol',
    'To verify',
    'https://www.google.com/maps/search/?api=1&query=Balinmanok+Beach+Dasol+Pangasinan',
    'Beach',
    'Dasol, Pangasinan'
),
(
    'Surip Beach',
    'Bani',
    'Free (verify)',
    'https://www.google.com/maps/search/?api=1&query=Surip+Beach+Bani+Pangasinan',
    'Beach',
    'Bani, Pangasinan'
),
(
    'Masamirey Beach',
    'Sual',
    'To verify',
    'https://www.google.com/maps/search/?api=1&query=Masamirey+Beach+Sual+Pangasinan',
    'Beach',
    'Masamirey, Sual, Pangasinan'
),
(
    'Sabangan Beach',
    'Agno',
    'To verify',
    'https://www.google.com/maps/search/?api=1&query=Sabangan+Beach+Agno+Pangasinan',
    'Beach',
    'Agno, Pangasinan'
),
(
    'Lucap Beach',
    'Alaminos City',
    'To verify',
    'https://www.google.com/maps/search/?api=1&query=Lucap+Beach+Alaminos+Pangasinan',
    'Beach',
    'Lucap, Alaminos City, Pangasinan'
),
(
    'Governor Island',
    'Alaminos City',
    'To verify',
    'https://www.google.com/maps/search/?api=1&query=Governor+Island+Hundred+Islands+Alaminos',
    'Island Beach',
    'Hundred Islands National Park, Alaminos City'
),
(
    'Quezon Island',
    'Alaminos City',
    'To verify',
    'https://www.google.com/maps/search/?api=1&query=Quezon+Island+Hundred+Islands+Alaminos',
    'Island Beach',
    'Hundred Islands National Park, Alaminos City'
),
(
    'Children Island',
    'Alaminos City',
    'To verify',
    'https://www.google.com/maps/search/?api=1&query=Children+Island+Hundred+Islands+Alaminos',
    'Island Beach',
    'Hundred Islands National Park, Alaminos City'
),
(
    'Marcos Island',
    'Alaminos City',
    'To verify',
    'https://www.google.com/maps/search/?api=1&query=Marcos+Island+Hundred+Islands+Alaminos',
    'Island Beach',
    'Hundred Islands National Park, Alaminos City'
);
