# Sven Yang — Personal Brand Homepage

A focused, photo-led single-page website for Sven Yang. It uses semantic HTML, responsive CSS, and a small amount of vanilla JavaScript, with no framework or build step.

## Page structure

- Header navigation with `Home` only
- Hero section with `images/personal-photo.jpg` and introduction copy
- Global trade section with `images/family-photo-red.jpg` and business story copy
- No additional sections, footer, or secondary pages

## Project files

- `index.html` — homepage structure and content
- `css/style.css` — editorial layout, responsive styles, and accessible motion settings
- `js/main.js` — lightweight reveal enhancement
- `images/personal-photo.jpg` — hero photograph
- `images/family-photo-red.jpg` — second homepage photograph
- `tests/validate-site.ps1` — dependency-free structural validation

## Preview locally

Double-click `index.html`, or run a local web server from this folder:

```powershell
python -m http.server 8000
```

Then visit `http://localhost:8000`.

## Validate

```powershell
powershell -ExecutionPolicy Bypass -File tests/validate-site.ps1
```

## Cloudflare Pages

This is a static site. In Cloudflare Pages, use the `main` branch, select no framework preset, leave the build command blank, and use the repository root as the output directory.

The photographs in this public repository are publicly accessible and downloadable.
