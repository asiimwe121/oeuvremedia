# Oeuvre Media website

The marketing site for **Oeuvre Media**, a film and video production company based in Entebbe, Uganda. The company makes films, documentaries, ads, event videos, photography, websites and graphics for brands and NGOs.

Live site: <https://oeuvremedia.org/>

The whole site is one static page. There is no framework, no build step and no package manager. Open `index.html` and it runs.

## What is on the page

| Section | What it does |
|---|---|
| Hero | Full-screen intro with rotating scenes and a 3D layer (Three.js). |
| Services | Eight service cards in a balanced, multi-column layout. Each card lifts, tilts toward the cursor and grows over its neighbours on hover. |
| Projects | "Projects that give back": an accordion gallery of social impact projects (Petals, Go to School, Pet a Tree, Mazoezi). Compact so the heading and gallery fit on one screen on desktop. |
| About | Vision and mission, and a statement whose words light up as you scroll. |
| Team | The people behind the work. |
| Contact | Contact details and a project brief form. |

Other features:

- Dark and light themes, following the visitor's system setting.
- Mobile menu drawer.
- Scroll effects: a progress bar across the top, content that fades in as it enters view, and a back-to-top button with a progress ring.
- A project brief form. It does not use a server: on submit it opens the visitor's email app with a pre-filled message.
- SEO and sharing metadata: canonical URL, Open Graph and Twitter cards, and JSON-LD structured data.
- Respects `prefers-reduced-motion`.

## Project structure

```
.
├── index.html     # the entire site: HTML, CSS and JavaScript in one file
├── images/        # all photos, logos, icons and the social share image
└── README.md
```

`index.html` refers to images by relative path (`images/...`), so keep the `images` folder next to it.

## Run it locally

The simplest way is to double-click `index.html`.

To serve it the way a host would, run any static server from the project folder, for example:

```bash
python3 -m http.server 8080
```

Then open <http://localhost:8080>.

## Deploy

Any static host works: GitHub Pages, Netlify, Cloudflare Pages, or a plain web server. There is nothing to build. Upload `index.html` and the `images` folder.

For GitHub Pages: go to **Settings → Pages**, choose the branch and the root folder, and save.

## Things you may want to change

**Service subpages.** The site contains eight full service pages (Digital Content, Ads, Events, Documentary Films, Films, Photography, Website Designing, Graphics Designing). They are switched off for now and the "Explore" links are hidden. To bring them back:

1. In the script, set `SUBPAGES_ENABLED = true`.
2. Remove the CSS block commented `Service subpages disabled`.

**Service card images.** The images for the service cards are in `images/` and are named `service-*.jpg`. Replace a file with the same name to change a card. Crop focus for each image is set inline on its `<img>` with `object-position`.

**Contact details.** The email address, phone numbers and social links are written directly in `index.html`. The brief form sends to the address in the `TO` variable in the form script.

**Colours and fonts.** Theme colours are CSS variables at the top of the `<style>` block (`:root`, plus the light theme override). Fonts are Unbounded, Instrument Sans and DM Mono from Google Fonts.

## External resources

The page loads two things from the network:

- Google Fonts (Unbounded, Instrument Sans, DM Mono)
- Three.js r128 from cdnjs, used for the 3D effect

Everything else is local.

## Browser support

Current versions of Chrome, Edge, Firefox and Safari. The card hover effect uses `:has()`; browsers without it still get the hover lift, just without dimming the other cards.

## License

All rights reserved by Oeuvre Media unless you add a licence file. Photos and logos belong to their owners and to Oeuvre Media's clients and partners.
