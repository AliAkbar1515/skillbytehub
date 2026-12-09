# Skillsbytehub SEO Agency Portal

Responsive React + Vite dashboard with Supabase Auth and Postgres.

## Included
- Email/password registration and login
- Dashboard summary
- Client, website, backlink, keyword, task, SEO report and team records
- Add, search, delete and CSV export
- Responsive desktop/mobile layout

## Scope notes
- Keyword positions are manually entered; live Google ranking retrieval is not included.
- Reports store report details and a URL; automatic PDF generation is not included.
- Team is a directory only, not a role/invitation permission system.
- Current RLS starter is for one trusted agency workspace: all authenticated users share records. Do not invite unrelated agencies. Add workspace membership and workspace-scoped RLS before multi-tenant use.

## Setup: Supabase
1. Create a project at https://supabase.com.
2. In SQL Editor, run all of supabase/schema.sql.
3. Copy the Project URL and publishable/anon key from Project Settings / API.
4. Never put the service_role key in frontend code.

## Deploy: Vercel
1. Open https://vercel.com and sign in with GitHub.
2. Add New, then Project, then import AliAkbar1515/skillbytehub.
3. Framework: Vite. Build command: npm run build. Output: dist.
4. Add environment variables VITE_SUPABASE_URL and VITE_SUPABASE_ANON_KEY.
5. Deploy. Vercel gives you a free vercel.app subdomain.

## Supabase Auth URLs
After deployment, open Authentication / URL Configuration. Set Site URL to your Vercel URL and add that URL to Redirect URLs. Email confirmation may need to be completed before first sign-in.

## Local development
Run npm install, copy .env.example to .env, fill in the two Supabase values, then run npm run dev. On Windows PowerShell use Copy-Item .env.example .env.

Only use the publishable/anon key in frontend environment variables. Never expose database passwords or service-role keys.
