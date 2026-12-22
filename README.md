# Equipotential Lab website

The public website for Equipotential Lab LLC. The current public site has a cover homepage, a Global Challenge page, and a Human Space Exploration page with in-page tabs for TASC, lunar colony planning, and lunar AI/data center research. Other legacy and detail-page files are retained in `dist/` but excluded from the published site for now.

## Preview locally

Build the current public pages and serve them locally:

```sh
sh scripts/build-public-site.sh .site-preview
python3 -m http.server 4173 --directory .site-preview
```

Open <http://localhost:4173>. No package installation or build is needed.

## Edit

- `dist/index.html` and `dist/home-vision.css`: deck-inspired cover homepage using the actual deck logo and Earth visual. The only call to action opens the Global Challenge page.
- `dist/global-challenge.html` and `dist/global-challenge.css`: physics challenge areas and their deck images. The Human Space Exploration panel links to its overview page.
- `dist/human-space-exploration.html`, `dist/topic-pages.css`, and `dist/space-topics.js`: on-screen tabs for TASC, lunar colony planning, and lunar AI/data center. Each tab switches a raised in-page panel containing the full topic content.
- `scripts/build-public-site.sh`: stages only the current public pages and their required assets. The GitHub Pages workflow publishes this staged directory, leaving unrelated legacy pages out of the live site.
- `dist/assets/physics-*.jpg`: image crops taken from the pitch deck’s Global Challenge slide.
- `dist/assets/tasc-workspace-2026-12-20.png`: the supplied TASC workspace screenshot used in the TASC tab.
- `dist/assets/tasc-memory-graph-2026-12-21.png`, `dist/assets/tasc-dipole-mesh-full-2026-12-21.png`, and `dist/assets/tasc-charging-comparison-2026-12-21.png`: supplied TASC research visuals shown below the workspace screenshot.
- `dist/assets/tasc-nasa-support-2026-12-22.png`: supplied NASA engineering needs graphic displayed beside the TASC title.
- `dist/assets/lunar-colony-planning-v2.png`: redesigned lunar colony concept shown prominently in the planning tab.
- `dist/assets/lunar-ai-data-center-2026-12-21.png`: supplied lunar data center concept shown at the same scale as the planning image.

## Company logo

The current public pages use the layered blue terrain mark and `equipotentiallab.` wordmark shown on the pitch deck cover.

- `dist/assets/brand/equipotentiallab-mark-deck.jpg`: layered blue mark extracted from the pitch deck cover.
- `dist/assets/brand/logo.png`: earlier transparent layered terrain logo.
- `dist/favicon.ico`: current layered logo at the root favicon path, also referenced by both public pages.
- `dist/assets/brand/logo-dark.svg` and `logo-dark.png`: transparent light logo for dark backgrounds.
- `dist/assets/brand/mark.svg` and `mark.png`: standalone blue monogram.

Primary blue: `#2c43ed`. Ink: `#20251f`. Light background: `#f5f6f2`. Light blue on dark backgrounds: `#b4c4ff`. Keep clear space around the mark of at least one quarter of its width. SVG wordmarks use Arial/Helvetica; the PNG exports preserve the rendered appearance without requiring fonts.

## GitHub Pages

Repository: [equipotential/website](https://github.com/equipotential/website).
The default Pages address, once hosting is enabled, is <https://equipotential.github.io/website/>.

1. Store this repository on GitHub with `main` as its default branch.
2. Under **Settings → Pages → Build and deployment**, select **GitHub Actions**.
3. Push to `main` or run **Deploy website to GitHub Pages** from the Actions tab.
4. The successful deployment provides the website URL under Settings → Pages.

The workflow stages and publishes only the homepage, Global Challenge page, and required assets from `dist/`. Source business documents, proposals, registration records, and TASC source code are not part of this repository. All asset URLs are relative, so the website works under a GitHub project URL and a custom domain.

## Point equipotentiallab.com to the website

GitHub stores and hosts the site; GoDaddy can continue to manage the domain.

1. Verify ownership of `equipotentiallab.com` in the GitHub account's Pages settings using the TXT record GitHub provides.
2. In this repository's **Settings → Pages**, set **Custom domain** to `equipotentiallab.com`.
3. At the domain's DNS provider, set these records. Replace existing conflicting web-hosting A/AAAA/CNAME or forwarding records for `@` and `www`; retain email records such as MX, SPF, DKIM, and DMARC.

   | Type | Name | Value |
   | --- | --- | --- |
   | A | @ | 185.199.108.153 |
   | A | @ | 185.199.109.153 |
   | A | @ | 185.199.110.153 |
   | A | @ | 185.199.111.153 |
   | CNAME | www | equipotential.github.io |

4. After GitHub's DNS check and certificate provisioning finish, enable **Enforce HTTPS** in Pages settings. DNS propagation can take up to 24 hours.

The custom domain is configured in GitHub settings. A `CNAME` file is not needed for this Actions workflow. Do not change the domain's nameservers just to use GitHub Pages.

Official references: [GitHub Pages workflows](https://docs.github.com/en/pages/getting-started-with-github-pages/using-custom-workflows-with-github-pages), [custom domains](https://docs.github.com/en/pages/configuring-a-custom-domain-for-your-github-pages-site/managing-a-custom-domain-for-your-github-pages-site), and [domain verification](https://docs.github.com/en/pages/configuring-a-custom-domain-for-your-github-pages-site/verifying-your-custom-domain-for-github-pages).

## Content basis

The Global Challenge page presents the physics challenge areas described in the pitch deck. TASC is identified as the first step under Human Space Exploration; lunar colony planning and lunar AI/data center work are labeled as research directions.
