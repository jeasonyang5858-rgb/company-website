# Sven Yang — Personal Brand Homepage

A one-page, photo-led personal website for Sven Yang. The site uses semantic HTML, responsive CSS, and a small amount of vanilla JavaScript. It has no framework, backend, database, or build dependency.

## Structure

- `index.html` — homepage content, navigation, metadata, and semantic page structure
- `css/style.css` — photo-derived palette, editorial layout, responsive rules, and accessible motion settings
- `js/main.js` — mobile menu, subtle reveal enhancement, and current year
- `images/personal-photo.jpg` — approved Hero photograph
- `tests/validate-site.ps1` — dependency-free structural validation
- `assets/` — reserved for future icons, downloads, and brand assets

Only the homepage exists today. The navigation already identifies future About, Blog, Projects, and Contact destinations, so those links can later be moved to separate pages without redesigning the homepage.

## Preview locally

The simplest option is to double-click `index.html`.

For a local web preview, open PowerShell in this folder and run:

```powershell
python -m http.server 8000
```

Then visit `http://localhost:8000`. Stop the preview with `Ctrl+C`.

To validate the site structure:

```powershell
powershell -ExecutionPolicy Bypass -File tests/validate-site.ps1
```

## Upload to GitHub

Before publishing, replace the email and social placeholders with accounts you want to make public. The family photo will become publicly downloadable after deployment.

1. Create an empty repository on GitHub, preferably private until the site is reviewed.
2. In this project folder, run:

```powershell
git add .
git commit -m "feat: build Sven Yang personal homepage"
git branch -M main
git remote add origin https://github.com/YOUR-USERNAME/sven-personal-blog.git
git push -u origin main
```

GitHub also documents an authenticated `gh repo create` flow for pushing an existing local repository: <https://docs.github.com/en/migrations/importing-source-code/using-the-command-line-to-import-source-code/adding-locally-hosted-code-to-github>

## Deploy with Cloudflare Pages

1. In Cloudflare, open **Workers & Pages**.
2. Choose **Create application → Pages → Connect to Git**.
3. Authorize GitHub and select this repository.
4. Select the production branch (`main`).
5. Choose no framework preset, leave the build command blank, and use the repository root as the site content location.
6. Save and deploy. Future pushes to `main` will trigger new production deployments.

Official guides:

- Git integration: <https://developers.cloudflare.com/pages/get-started/git-integration/>
- Static HTML: <https://developers.cloudflare.com/pages/framework-guides/deploy-anything/>
- Custom domains: <https://developers.cloudflare.com/pages/configuration/custom-domains/>

For a custom domain, open the Pages project, choose **Custom domains → Set up a domain**, and follow Cloudflare’s DNS prompts. An apex domain must use the relevant Cloudflare zone and nameservers; a subdomain can use a CNAME to the project’s `pages.dev` address after it is associated in the Pages dashboard.

## Recommended expansion order

1. Replace contact placeholders and add verified social profiles.
2. Create the About page with a timeline, values, and a restrained family introduction.
3. Create the Blog index and reusable article template; start with Markdown files in the repository.
4. Add the Projects page only when there are public stories that do not expose confidential business information.
5. Add a lightweight Git-based CMS only after publishing regularly; Decap CMS or a Cloudflare-compatible headless CMS can be evaluated then.
6. Expand SEO with article metadata, canonical URLs, XML sitemap, robots file, Open Graph image, and structured data after the custom domain is confirmed.
