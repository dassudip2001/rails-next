## Rails + Next.js Monorepo

This repository contains a Rails backend (`magic_app`) and a Next.js frontend (`magic_app_ui`) living side by side.

### Project structure

- **`magic_app`**: Rails app (API + background jobs, etc.)
- **`magic_app_ui`**: Next.js app (React frontend)

### Prerequisites

- **Ruby**: see `magic_app/.ruby-version` and `magic_app/Gemfile`
- **Bundler**: `gem install bundler`
- **Node.js + pnpm/bun/npm**: see `magic_app_ui/package.json` and `magic_app_ui/README.md`
- **PostgreSQL** (or whatever DB is configured in `magic_app/config/database.yml`)

### Setup

From the repo root:

1. **Install backend dependencies**
   - `cd magic_app`
   - `bundle install`
2. **Configure database**
   - Update `config/database.yml` as needed.
   - `bin/rails db:prepare`
3. **Install frontend dependencies**
   - `cd ../magic_app_ui`
   - Install deps using your preferred package manager (e.g. `pnpm install`, `npm install`, or `bun install`).

### Running the apps in development

In two terminals from the repo root:

- **Backend (Rails)**
  - `cd magic_app`
  - `bin/dev` (or `bin/rails server` if you prefer)

- **Frontend (Next.js)**
  - `cd magic_app_ui`
  - `pnpm dev` / `npm run dev` / `bun dev`

Then open the frontend URL (usually `http://localhost:3000`) in your browser. The frontend will call the Rails backend based on whatever API base URL is configured in the Next.js app.

### Tests

- **Rails tests**: from `magic_app`, run `bin/rails test` (and any other test commands you add).
- **Next.js tests/linting**: from `magic_app_ui`, use the scripts defined in `package.json` (for example `pnpm lint` or `npm test`).

### Deployment

This repo includes CI and deployment-related configuration under `magic_app/.github/` and `.kamal/` (and any deployment config you add for `magic_app_ui`). Adapt those settings to your environment and hosting provider.