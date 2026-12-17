# lewismsparlin.com

Bridgetown source for Lewis M Sparlin’s personal website.

## Local development

Prerequisites:

- Ruby 4.0.10 (see `.ruby-version`)
- Node 22+
- Bundler

```sh
bundle install
npm install
bin/bridgetown start
```

Open <http://localhost:4000>.

## Build

```sh
BRIDGETOWN_ENV=production npm run build
```

This runs esbuild, then `bin/bridgetown build`. The static site is generated in `output/`.

## Deploy

The site is a static [Railway Website](https://docs.railway.com/websites): Railway builds it from GitHub and serves `output/` from its CDN. See the Deployment section of `AGENTS.md` for the service settings.

## Content notes

- Homepage content lives in `src/index.md`.
- Site metadata and contact links live in `src/_data/site_metadata.yml`.
- Add writing in `src/_posts` using Bridgetown’s `YYYY-MM-DD-title.md` convention.
- Layouts and shared partials live in `src/_layouts`, `src/_partials`, and `src/_components`.
