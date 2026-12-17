# Project context

This is a Bridgetown static site for Lewis M Sparlin’s personal website, lewismsparlin.com. See `README.md` for setup and local development.

## Design and content

Keep the tone simple and preserve the light, terminal-inspired aesthetic: monospace headings and navigation, shell-style labels (`~$`, `~/`, `//`, `./`), dark text with purple accents, a subtle pastel background, and a rounded main panel with generous whitespace. Body copy stays readable and conversational; this is not a literal terminal emulator.

Keep content purposeful and grounded in the owner’s voice. Support new posts and sections as the site grows, without adding filler or inventing personal claims.

## Key paths

- `src/`: pages, posts, layouts, partials, and components.
- `src/_data/site_metadata.yml`: site metadata and contact links.
- `frontend/`: frontend assets; `esbuild.config.js` configures asset compilation.
- `config/initializers.rb`: Bridgetown configuration.
- `output/`: generated site; edit source files, not build output.

## Development and build

- Install dependencies: `bundle install` and `npm ci` (Ruby 4.0.10, Node 22+).
- Start local development: `bin/bridgetown start` (localhost:4000).
- Build assets and site: `npm run build` (runs `npm run esbuild`, then `bin/bridgetown build`; writes `output/`). Add `BRIDGETOWN_ENV=production` for production output: a development build injects Bridgetown's live-reload script into every page.

## Deployment

Hosted as a static [Railway Website](https://docs.railway.com/websites): Railway builds every push to `main` and serves `output/` from its CDN. No container runs in production. There is no Railway config file in the repo; the build comes from Railpack's detection and the settings below live on the Railway service.

- Service type Website; Website type Static site with output directory `output` (`website.static = "output"` in the environment config).
- Variable `BRIDGETOWN_ENV=production`. Don't set `NODE_ENV=production`: esbuild and PostCSS are devDependencies the build needs.
- Railpack detects Ruby (`Gemfile`) with Node (`package.json`), installs the Ruby in `.ruby-version` and its default LTS Node, runs `bundle install`, `npm install` and `npm run build`. It also plans `bundle exec rackup config.ru` as a start command; the Static site setting means it never runs. Left on Detected, the service could run as a billed Ruby server.
- Railway's build container sets no UTF-8 locale, so `config/initializers.rb` sets Ruby's default external encoding to UTF-8; without it the build fails on non-ASCII template text.
- `src/_headers` sets response headers (`config/initializers.rb` adds it to Bridgetown's `include` list). Every matching rule applies: `/*` adds the security headers to every response, including the 404, and `/_bridgetown/static/*` (content-hashed esbuild output) adds a one-year immutable `Cache-Control`. Don't put `Cache-Control` on `/*`.
- Railway serves everything else (HTML, `favicon.ico`, `apple-touch-icon.png`, `images/`) with `max-age=0, must-revalidate` and an `ETag`, pre-compresses with Brotli and gzip, and serves `404.html` with status 404 for unknown paths.

## Working conventions

Use branches and pull requests for changes; do not push changes directly to `main`. Keep changes small and preserve the static-site deployment model. Validate site or asset changes with the build command above; verify dependency, build or `src/_headers` changes on a Railway deploy (check headers with `curl -sI`).
