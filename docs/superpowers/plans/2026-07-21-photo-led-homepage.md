# Photo-Led Homepage Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development (recommended) or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Build Sven Yang's responsive, one-page personal brand homepage around the supplied family photograph.

**Architecture:** A semantic `index.html` owns content and future navigation placeholders, `css/style.css` owns the complete responsive visual system, and `js/main.js` adds only mobile navigation and progressive reveal behavior. A dependency-free PowerShell validation script checks the contract so the site remains portable.

**Tech Stack:** HTML5, CSS3, vanilla JavaScript, PowerShell validation

## Global Constraints

- Build one homepage only.
- Use the supplied photograph as the main Hero visual.
- Use no backend, database, framework, package manager, or server dependency.
- Keep all current business projects, company names, brands, and products out of the copy.
- Support desktop and mobile layouts, keyboard navigation, reduced motion, GitHub, and Cloudflare Pages.

---

### Task 1: Define and validate the static-site contract

**Files:**
- Create: `tests/validate-site.ps1`

**Interfaces:**
- Consumes: expected homepage content and file structure
- Produces: a nonzero exit code for missing requirements and `PASS` for a complete site

- [ ] **Step 1: Write the failing contract test**

The script checks the four required deliverables, semantic landmarks, exact section headings, the supplied image path, accessible mobile navigation, the viewport declaration, and responsive/reduced-motion CSS.

- [ ] **Step 2: Run test to verify it fails**

Run: `powershell -ExecutionPolicy Bypass -File tests/validate-site.ps1`

Expected: nonzero exit with `Missing required file: index.html`.

### Task 2: Build the complete responsive homepage

**Files:**
- Create: `index.html`
- Create: `css/style.css`
- Create: `js/main.js`
- Create: `images/personal-photo.jpg`

**Interfaces:**
- Consumes: the content brief and `images/personal-photo.jpg`
- Produces: six semantic homepage regions and a keyboard-accessible mobile menu

- [ ] **Step 1: Copy the approved photo**

Copy the supplied JPG byte-for-byte to `images/personal-photo.jpg` so source quality is preserved.

- [ ] **Step 2: Implement semantic content**

Use `<header>`, `<nav>`, `<main>`, `<section>`, `<article>`, and `<footer>`. Keep future pages as clearly labeled inactive links while the primary story CTA targets the on-page story preview.

- [ ] **Step 3: Implement the photo-derived visual system**

Use warm ivory `#f4f0e8`, paper white `#fbfaf7`, sage `#405d56`, charcoal `#20231f`, and warm taupe `#9a7b60`. Use an editorial serif stack for headlines and a clean system sans-serif stack for body text.

- [ ] **Step 4: Add minimal progressive enhancement**

`js/main.js` toggles `aria-expanded`, closes the menu after selection or Escape, and adds reveal classes only when the browser supports `IntersectionObserver` and motion is allowed.

- [ ] **Step 5: Run test to verify it passes**

Run: `powershell -ExecutionPolicy Bypass -File tests/validate-site.ps1`

Expected: `PASS: Sven Yang homepage contract validated.`

### Task 3: Document use and verify delivery

**Files:**
- Create: `README.md`

**Interfaces:**
- Consumes: the finished site structure
- Produces: local preview, GitHub, Cloudflare Pages, and future expansion guidance

- [ ] **Step 1: Write practical operating instructions**

Document direct-file preview and `python -m http.server 8000`, GitHub repository upload, Cloudflare Pages deployment with no build command and `/` output, custom domain setup, and the next recommended expansion order.

- [ ] **Step 2: Run full verification**

Run the contract test, `git diff --check`, and a local HTTP request against a temporary `python -m http.server` process.

Expected: contract `PASS`, no whitespace errors, and HTTP status `200`.

