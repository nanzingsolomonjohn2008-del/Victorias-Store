# Victorias-Store
Business website

## Content management

The store product list is managed with Decap CMS. To deploy the static site for free on Netlify:

1. Import this GitHub repository as a new site in Netlify. `netlify.toml` sets the publish
   directory to `victorias website`; no build command is required.
2. In the Netlify site settings, enable **Identity** and set registration to invite-only.
3. Under **Identity > Services**, enable **Git Gateway**.
4. Invite only `nanzingsolomonjohn2008@gmail.com` and `injiwisdom765@gmail.com` through Identity.
   The CMS also checks that the signed-in email is one of these addresses. Do not invite other
   accounts: invite-only registration and the Identity invitation list enforce access; the
   website-side check is an additional safeguard, not a substitute for provider access controls.
5. Open `https://YOUR_SITE.netlify.app/admin/`, sign in, and edit products in
   **Products > Store Products**. Publishing commits the changes to this repository and triggers
   a new deployment.

Git Gateway works with Netlify Identity on all plans, including Free, but Netlify now marks
Git Gateway as deprecated and does not recommend new configurations. If it is unavailable in
your Netlify site settings, Decap CMS needs a separate GitHub OAuth gateway before editors can
sign in.

Product data is stored in `victorias website/content/products.json`.

Create categories in the CMS **Categories** collection first. When adding or editing a product,
choose one of those categories in its **Category** field. The store automatically adds a filter
for each category used by a product. Reassign or remove products before deleting a category.

The current Pots listings are marked **TEST** and use approximate sample prices and original
illustrations. Replace them with actual stock, prices, and photos before taking customer orders.
