# md101-final-a-beach-finder-BSIT-B

# Beach Finder

**Course:** MD 101 · Final Lab Exam  **Section:** III-BSIT-B  

Beach Finder lists beaches in Pangasinan with their address, distance from you, star rating, entrance fee and a map link. The list is stored in a Cloudflare D1 database and shared by every phone through a Cloudflare Worker API.

## Members and roles
| Members | Role |
|---|---|
| Ceejay  | Leader |
| Crisinio | Backend (D1 + Worker) |
| Crisinio/John Baltazar | Navigation (MainActivity, fragments, bottom bar, drawer) |
| Crisinio/John Baltazar| Data screens (RecyclerView, Detail, Volley CRUD) |
| Danjie/John Eric Geda | Design and docs |

## Worker API
`https://beach-api.crisiniocorpuz13.workers.dev/beaches`

| Method | Route | Does |
|---|---|---|
| GET | /beaches | all rows |
| POST | /beaches | add a row (201); with an old `id` it **restores** a deleted beach (same id and star votes) |
| PUT | /beaches/{id} | change a row, or add a star vote with `{"rate": 4}` |
| DELETE | /beaches/{id} | delete a row |

## Features (must-haves)
1. **Chapter 5:** Categories screen = fixed list from an array (`CATEGORIES`) in a RecyclerView, click handled with `when`; ACTION_VIEW map link; `BeachDetailActivity`; RecyclerView of beaches.
2. **Fragments:** `MainActivity.showFragment()`, 3 bottom tabs (Favorite, Home, Top Rated), app drawer (Home, Favorite Beaches, Top Rated, Categories, Add Beach, Terms & Privacy, About Us). Back goes to Home first, and only Home exits the app.
3. **D1 table:** `beaches` (name, town, fee, map_url, image_url, gallery, category, address, lat, lng, rating_total, rating_count), 12 rows, `worker/schema.sql`.
4. **Worker API:** `worker/src/index.js`.
5. **CRUD in the app (Volley):** list loads on tab open and after changes; **Add Beach** (drawer item, pop-up form -> POST; no latitude/longitude to type: the app finds the beach's coordinates from the map link or the phone's place lookup); **Update beach** (Detail button, the same form filled in, button says Update -> PUT); delete with a confirm pop-up (Detail button or long-press in the list) followed by a bottom message with a **Restore** button (POST with the old id); **Rate this beach** (1-5 stars) saves to D1 and feeds the Top Rated list.

## Libraries (besides the Android Studio defaults)
| Library | What it does in the app |
|---|---|
| Volley | GET/POST/PUT/DELETE calls to the Worker (`Api.kt`) |
| RecyclerView | The beach list (`BeachesFragment`, `BeachAdapter`) |
| Glide | Loads each beach photo from `image_url` (list and Detail) |
| Gson | Turns the Worker's JSON into `Beach` objects (`Api.kt`) |
| CardView | Each beach is shown as a rounded card (`item_beach.xml`) |
| ViewPager2 | Swipe through all the photos of a beach on the Detail screen (`GalleryAdapter`) |

## Other features
- **Beach cards:** photo, beach name (bold), distance in KM from the phone (top right), full address and stars with the average rating. The distance is a straight line from the phone's location (permission asked once; "-- KM" when denied).
- **Top Rated:** bottom tab and drawer item; beaches sorted by average stars, then by number of votes.
- **Rate this beach:** Detail screen. The phone remembers its own vote, so rating again changes the vote instead of adding a new one.
- **Favorites:** tap the heart on a beach; the Favorite tab lists them (saved on the phone).
- **Photo gallery:** Detail screen shows the main photo plus the extra photos from the `gallery` column.
- **Categories:** White Sand, Island, Town Beach, Resort, Surf & Adventure. The Categories screen shows how many beaches each has; tap one to list them.

## Run the Worker
```bash
cd worker
npx wrangler d1 execute beachfinder --remote --file=schema.sql   # WARNING: drops and recreates the table (needed once for the new columns)
npx wrangler deploy
```
Then open `https://beach-api.crisiniocorpuz13.workers.dev/beaches` in a browser to see the data.

## Notes
Sample star votes and the approximate coordinates of some beaches are marked in `worker/schema.sql`; check them before the demo.
No Cloudflare login, API token or password is stored in this repo.

## Map and distance
- **Open map & directions** (Detail) opens Google Maps with a route from the user's own location pin to the beach pin.
- **Distance (KM)** appears on every card and on the Detail screen by itself as soon as the location permission is allowed.
- Beaches saved without coordinates (lat/lng = 0 in D1) get them from the phone: coordinates in the map link, else Android's place lookup (Geocoder), else the centre of the town (approximate). The result is remembered on the phone.
