-- Scraps stores each complete project as JSONB to preserve its existing format.
create table if not exists public.scrapbook_projects (
  id text primary key,
  project_data jsonb not null check (
    coalesce(
      jsonb_typeof(project_data) = 'object'
      and project_data ->> 'id' = id
      and jsonb_typeof(project_data -> 'pages') = 'array',
      false
    )
  )
);

-- Intentionally open for the current prototype. Anyone with the app's public
-- key can read, insert, update, and delete scrapbook rows. Add authentication
-- and row-level security before storing private data.
alter table public.scrapbook_projects disable row level security;
grant usage on schema public to anon, authenticated;
grant select, insert, update, delete
  on public.scrapbook_projects to anon, authenticated;
