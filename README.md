# Badminton League

## Setup

**Requirements:** Ruby (see `.ruby-version`), PostgreSQL, Bundler.

```bash
bundle install
bin/rails db:create db:migrate db:seed
```

Seed user (optional): `demo@example.com` / `password123`

```bash
bin/rails server
```

Visit `http://localhost:3000`.

```bash
bin/rails test
```

Configure the database in `config/database.yml` if needed.
