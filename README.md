# Nook

Studio notes. One room. Billing is still the invoice on Friday.

![Landing](docs/landing.png)

Notes:

![Notes](docs/notes.png)

Phone:

![Phone](docs/mobile.png)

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

- `mina@nook.test` / `nook-mina`
- `owner@nook.test` / `nook-owner`
