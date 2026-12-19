# All Cards Print — Cloudflare Free Deploy

Real version: **Pages** (website) + **Workers** (API) + **D1** (database), free tier.
- Website project: `allcardsprint` → https://allcardsprint.pages.dev
- API worker: `allcardsprint-api` → https://allcardsprint-api.<account>.workers.dev
  (frontend default API URL: https://allcardsprint-api.bit23aiml06.workers.dev)
- Database: `allcardsprint-db`

## Features
Register/login (SHA-256 salted password), retailer/distributor (20% off),
wallet + ledger, ₹100 welcome bonus, Razorpay recharge + webhook auto-credit,
UPI recharge owner-approve, 16 LIVE services (Farmer ₹30), print jobs
(upload front/back, PVC 85.6×54 / A4 / 4×6, copies), Farmer ID manual maker
fields, transactions, support tickets, admin (first registered user = owner)
approve recharge + pricing.

**Lawful only:** customer uploads own document with consent. No Aadhaar/PAN/
mobile lookup by number, no OTP bypass, Aadhaar masked last-4, no govt branding.

## Deploy (dashboard, no terminal)
1. Cloudflare → Storage & Databases → D1 → Create `allcardsprint-db` → Console → paste `schema.sql` → run.
2. Workers & Pages → Create Worker `allcardsprint-api` → paste `worker/src/index.js` → Deploy.
3. Worker Settings → Bindings → D1 binding `DB` → `allcardsprint-db`.
4. Worker Settings → Variables/Secrets: `RAZORPAY_KEY_ID`, `RAZORPAY_KEY_SECRET`,
   `RAZORPAY_WEBHOOK_SECRET` (same Razorpay account as ScanPayPrint; enter in dashboard, never in chat/code).
5. Razorpay → Webhooks → add `https://allcardsprint-api.<account>.workers.dev/api/razorpay/webhook`,
   event `payment.captured`, secret = same webhook secret.
6. Workers & Pages → Create → Pages → Direct upload → project `allcardsprint` →
   upload zip of `public/index.html` + `public/_headers`.
7. Test: open site, register first (owner/admin), wallet ₹100 dikhega, Farmer job ₹30 test.

## Deploy (wrangler)
```
npm i -g wrangler && wrangler login
wrangler d1 create allcardsprint-db   # id wrangler.toml me bharo
wrangler d1 execute allcardsprint-db --remote --file=schema.sql
wrangler deploy
wrangler secret put RAZORPAY_KEY_ID
wrangler secret put RAZORPAY_KEY_SECRET
wrangler secret put RAZORPAY_WEBHOOK_SECRET
wrangler pages deploy public --project-name=allcardsprint
```

## Free limits
Workers 100k req/day, D1 5GB, Pages free. File upload ~1.5MB (D1 base64).
