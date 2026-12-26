# Listing properties and accounts

One place per marketing repo that says which websites and social accounts we own. Two CSV files in `data/analytics/`, with a short README beside them. The first example, and the scripts that read these files, are in `life-itself/marketing`; `datopian/marketing` and `datasets/marketing` use the same columns.

**`properties.csv`**, one row per website:

`slug,name,url,family,status,analytics_tool,analytics_id,ga4_property_id,owner_account_guess,conversion,conversion_source,notes`

- `family`: who owns it (`life-itself`, `datopian`, `personal`).
- `status`: `promoted`, `active` or `dormant`.
- `analytics_tool`: `ga4`, `umami`, `posthog`, `none` (checked, no tag) or `unknown` (not checked).
- `conversion`: what counts as success, such as a sign-up; `conversion_source`: where that number lives.

**`social-accounts.csv`**, one row per account or community:

`site,name,platform,handle,platform_id,url,login,status,goal,notes`

- `site`: the slug of the website it belongs to. A person's own account uses a slug for the person.
- `status`: `active`, `waiting` (ours, set-up not finished), `dormant` or `unchecked`. In `life-itself/marketing`, `active` also means the daily pull reads it.
- `login`: a sign-in name only.

```csv
site,name,platform,handle,platform_id,url,login,status,goal,notes
datahub,DataHub,bluesky,datahub.io,did:plc:gban2v3xjcma4ebe57bqtwzp,https://bsky.app/profile/datahub.io,,active,,Posts by itself three times a day.
```

Rules:

- **One home per property.** A site or account is listed in one repo only. When it moves, move the row.
- **Never put passwords, tokens or keys in these files.** Tracking ids are public.
- **Don't guess.** Open the site or account before writing `active`. A 200 from X, Instagram or Threads proves nothing: they return it for names that don't exist. Write `unchecked` and say why.
- A repo that covers one product still uses these files, so tools and agents can read every repo the same way.
