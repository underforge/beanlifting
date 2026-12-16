# BeanLifting

A 12-month gym plan and workout logger for phone and tablet. It's a single static page hosted on GitHub Pages, and it saves to Supabase.

- `index.html`: the app
- `starter.js`: the starter exercise library, loaded once from the app
- `config.js`: Supabase project URL and anon key (public by design; row level security protects the data)
- `setup.sql`: run once in the Supabase SQL editor to create the `beanlifting_docs` table and its policies
