# Personal Brand Website

A static personal website for Enoch Adesanya. It has four pages: Home, About, Resume/CV and Projects. It uses HTML, CSS and vanilla JavaScript. Pico CSS 2.1.1 provides the base design system. The site is hosted on Cloudflare Pages.

## Project structure

```
.
├── index.html          Home page
├── about.html          About Me page
├── resume.html         Resume/CV page
├── projects.html       Projects/Portfolio page
├── assets/
│   ├── css/            Pico CSS (vendored) and custom styles
│   ├── js/             Theme, projects and general scripts
│   ├── images/         Site images
│   └── documents/      Downloadable CV (resume.pdf)
├── data/               Project and GitHub repository JSON
├── favicon/            Favicon files
├── licenses/           Third-party licences
├── scripts/            Maintenance scripts
├── _redirects          Cloudflare Pages redirect for /favicon.ico
├── robots.txt
├── sitemap.xml
└── README.md
```

## Preview locally

Run a local web server from the project root:

```sh
python3 -m http.server 8000
```

Open <http://localhost:8000> in a browser. Do not open the HTML files directly from disk. Some browsers block `fetch()` requests to local files.

## Change the site name

The site name appears in each page title, the nav brand and the footer. Use the rename script:

```sh
./scripts/set-site-name.sh "New Name"
```

The script reads the current name from the nav brand in `index.html`. It updates all four HTML pages.

## Favicon

The favicon files are in `favicon/`:

- `favicon.ico`: first fallback icon with 16, 32 and 48 px sizes (HTML links declare `sizes="32x32"` intentionally so Chromium prefers `favicon.svg`).
- `favicon-32x32.png`: PNG fallback for browsers that prefer raster icons.
- `favicon.svg`: scalable icon for modern browsers.
- `apple-touch-icon.png`: opaque 180 px icon for iOS home screens.

`_redirects` redirects direct `/favicon.ico` requests to `/favicon/favicon.ico` on Cloudflare Pages so there is only one copy to maintain.

The icon is an "EA" monogram in white on Pico's primary blue (`#0172ad`). Replace these files to change the icon. If you rename a file, update the `<link>` tags in each page.

Each `<link>` includes `?v=1`. Increment that number after you replace an icon file. This bypasses browser favicon caches.

## Pico CSS

Pico CSS 2.1.1 is stored in `assets/css/pico.min.css`. The site does not load Pico CSS from a CDN. The MIT licence is in `licenses/pico-css-MIT.txt`.

Custom styles are in `assets/css/style.css`. Load the custom stylesheet after Pico CSS so that it can override Pico defaults. Do not edit `pico.min.css`.

## Deployment

The site is static and has no build step.

1. Push the repository to GitHub.
2. In Cloudflare Pages, create a project and connect the GitHub repository.
3. Leave the build command empty and set the output directory to `/`.
4. Deploy the project.

Cloudflare Pages provides HTTPS and a `pages.dev` URL. Add a custom domain in Cloudflare Pages when needed. After deployment, update `sitemap.xml` and `robots.txt` with the final URL.
