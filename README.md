# ImStillHere

Personal portfolio site for [Alberto Bandini](https://github.com/Scevola44).

Built with [Astro](https://astro.build) + Tailwind CSS, based on the [`career-portfolio-template`](https://github.com/nbakh16/career-portfolio-template) by nbakh16.

Deployed to GitHub Pages at https://portfolio.albertobandini.eu/

## Editing content

All content lives in plain JSON under `src/data/`:

| File              | What it controls                                                            |
| ----------------- | --------------------------------------------------------------------------- |
| `home.json`       | Name, intro paragraph, fallback photo, resume PDF link, icons & contacts    |
| `resume.json`     | Experience, education, skills, languages, certificates (JSON Resume schema) |
| `tech.json`       | Tech-stack section: categorised skills with proficiency level + icons       |
| `featured.json`   | Curation overlay for the Portfolio (`pinned`: order, `hidden`: drop)        |
| `projects.json`   | **Generated** on every build — do not edit by hand                          |

The Portfolio section is fetched from the GitHub REST API at build time
(`scripts/fetch-github-projects.mjs`) for the user `Scevola44`. New repos
appear automatically; tweak `featured.json` to pin or hide individual ones.

To change the colour palette, edit `src/config.ts` and pick one of:
`default`, `strategic`, `innovator`, `executive`.

To set your profile picture, add `src/assets/profile.jpg`: see
[`src/assets/`](src/assets/README.md).

## Local development

```sh
npm install
npm run dev      # runs the GitHub fetch then starts http://localhost:4321/
```

## Build & preview

```sh
npm run build
npm run preview
```

## Deploy

Pushing to the `main` branch triggers `.github/workflows/deploy.yml`, which
builds the resume PDFs, runs the GitHub fetch, builds the site, and publishes it to GitHub Pages.

## Resume PDF

The LaTeX sources live in [`resume/`](resume/). Run `make -C resume` to rebuild
`public/Alberto_Bandini-Resume.pdf` (English) and
`public/Alberto_Bandini-Resume-IT.pdf` (Italian), which the site's download
buttons link to.
