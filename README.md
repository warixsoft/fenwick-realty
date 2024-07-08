# Fenwick

Independent agency in Dulwich. A short list of houses. Buyers send a note. The board sees who is asking.

![Landing](docs/landing.png)

What is on:

![Listings](docs/listings.png)

Web is `apps/web`. Phone is `apps/mobile`. SQL is in `supabase/`. Card payments are not in this app.

## Run

```
cp .env.example apps/web/.env.local
cd apps/web && npm install && npm run dev
```

```
cd apps/mobile
flutter pub get
flutter run --dart-define=SUPABASE_URL=... --dart-define=SUPABASE_ANON_KEY=...
```

After `seed.sql`:

- `mara@fenwick.test` / `fenwick-mara` — looking
- `board@fenwick.test` / `fenwick-board` — agent
