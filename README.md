# TANSIF AGRO FARM

Mobile-first Bengali storefront for TANSIF AGRO FARM, Potia, Chattogram.

## Included
- Responsive public storefront with the 19 poultry types and category/search filters.
- Product prices and photos can be loaded from the API after backend setup.
- Customer order form saves the order in D1 first, then opens WhatsApp when the API is connected.
- Private Admin dashboard at `/admin.html` for product CRUD, prices, stock, photos, and order-status updates.
- Cloudflare Worker API, D1 schema/seed data, and R2 image upload endpoint.
- GitHub Actions workflow for GitHub Pages.

## Hosting status
The code is committed, but the production services are **not yet provisioned or live**. GitHub Pages currently needs to be enabled in repository Settings → Pages → Build and deployment → Source → GitHub Actions. The latest workflow could not pass the Pages configuration step while Pages was not enabled.

The Cloudflare backend also needs a Cloudflare account authorization and resource creation. The repository does not contain any credentials or tokens.

## Cloudflare setup required before Admin and saved orders work
1. Create a D1 database named `tansif-agro-farm-db`.
2. Create an R2 bucket named `tansif-agro-farm-images`.
3. Replace `REPLACE_WITH_D1_DATABASE_ID` in `wrangler.toml` with the D1 database ID.
4. Apply `migrations/0001_initial.sql` to the D1 database.
5. Set the Worker secret `ADMIN_PASSWORD` using Wrangler/Cloudflare dashboard. Do not commit it.
6. Deploy the Worker from this repository's root using Wrangler.
7. Set `window.TAF_API_BASE` in `config.js` to the deployed `https://...workers.dev` URL.
8. Deploy the latest commit to GitHub Pages.

## Important
- Until the Cloudflare API is deployed and configured, the public catalog uses its built-in list and the order form opens WhatsApp directly; those fallback WhatsApp messages are **not saved** in a database.
- Admin login, shared product updates, uploaded image storage, and persistent orders require the backend setup above.
- Prices are not invented or prefilled. Enter current prices and stock through Admin after setup.
- Facebook Page auto-posting is intentionally excluded.
- Keep `ADMIN_PASSWORD`, Cloudflare API tokens, and other secrets out of GitHub and chat.
