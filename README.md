# TANSIF AGRO FARM

Mobile-first Bengali storefront for TANSIF AGRO FARM (Potia, Chattogram).

## Current stage
- Responsive public-facing storefront and poultry category listing.
- Search and category filters for 19 poultry types.
- WhatsApp order-message form (opens WhatsApp; it does not save an order to a database).
- Static GitHub Pages deployment workflow.

## Important limitations
This is currently a **static website**. There is no secure Admin dashboard, database-backed inventory, persistent order storage, or Facebook auto-post integration yet. Those require a backend (planned: Cloudflare Workers + D1 + R2) and owner-authorized account setup. Do not put API tokens, passwords, or secrets in this repository.

Product prices are intentionally not displayed as live prices. Confirm current price, stock, and delivery availability with the farm before ordering.

## Publish with GitHub Pages
In repository **Settings → Pages**, choose **GitHub Actions** as the Build and deployment source. The workflow in `.github/workflows/pages.yml` will deploy on pushes to `main`. GitHub Pages must be enabled in repository settings first.
