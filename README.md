# RCIB ITEM CONDITION QC — shared warehouse photo reference

Created by Satyam Tripathi.

## Included layout
- **IWIT:** 10 photo slots total: 5 Fresh + 5 Damage. Every slot displays item name and description.
- **RWIT → Inward Bulk:** Food, Drinks and Packaged Item. Each category has 20 slots: 10 Fresh + 10 Damage.
- **RWIT → Damage Area:** 20 slots: 10 Received + 10 Doesn't Receive. Every slot has an item name and description.
- **RWIT → Bad IWIT:** 3 Received + 3 Doesn't Receive photo slots, plus 4 editable QC point boxes.
- Employees can view the shared gallery without logging in. Admin key is required to upload/replace photos and edit QC points.

## Deploy with Cloudflare
This project uses Cloudflare Workers (website/API), D1 (shared item details), and R2 (shared image storage).

1. Create a Cloudflare D1 database, e.g. `warehouse-damage-db`.
2. Create an R2 bucket, e.g. `warehouse-damage-photos`.
3. Replace `REPLACE_WITH_YOUR_D1_DATABASE_ID` in `wrangler.toml` with your D1 database ID.
4. Run the SQL in `schema.sql` in the D1 console, or run:
   `npx wrangler d1 execute warehouse-damage-db --remote --file=./schema.sql`
5. Set a strong admin password/key:
   `npx wrangler secret put ADMIN_KEY`
6. Deploy:
   `npx wrangler deploy`

`public/index.html` is served to all employees from the same deployment. The D1 database and R2 bucket make uploaded item photos and descriptions visible across employee devices.

## Important
- Do not share the admin key with employees.
- The included admin login is a shared secret, not individual employee accounts.
- Keep the Cloudflare project private to authorized administrators and use the deployed HTTPS URL for staff.
- If the previous starter has already been deployed, the new schema adds columns and a new table. Back up existing data before applying schema changes; an existing `items` table may need a migration rather than rerunning `CREATE TABLE`.
