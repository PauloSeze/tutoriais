-- Tabela tutorial_leads — captura leads via form do tutorial
-- Rode no Supabase Studio: https://supabase.midwestengenharia.com.br/studio → SQL Editor
create table if not exists public.tutorial_leads (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz default now() not null,
  -- campos do form
  name text not null,
  email text not null,
  instagram text,
  whatsapp text,
  source text,                    -- ex: "ig-comment-claude", "linkedin-post", "direct"
  tutorial text not null,         -- slug do tutorial (ex: "claude-code-video-editing")
  -- meta
  user_agent text,
  referrer text,
  ip_country text,                -- preenchido server-side se quiser (deixa null por enquanto)
  -- opt-ins
  consent_marketing boolean default false,
  -- raw payload pra futuro (se mudar form)
  raw jsonb
);

-- index pra dedup por email+tutorial (não único; permite re-entrada mas indexável)
create index if not exists idx_tutorial_leads_email on public.tutorial_leads(email);
create index if not exists idx_tutorial_leads_tutorial on public.tutorial_leads(tutorial);
create index if not exists idx_tutorial_leads_created on public.tutorial_leads(created_at desc);

-- RLS: public pode INSERT (form anônimo). SELECT só com service_role.
alter table public.tutorial_leads enable row level security;

-- Permite INSERT do role anon (sem login). Não permite SELECT/UPDATE/DELETE.
drop policy if exists "anon insert tutorial_leads" on public.tutorial_leads;
create policy "anon insert tutorial_leads"
  on public.tutorial_leads
  for insert
  to anon
  with check (true);

-- Comentário pra docs
comment on table public.tutorial_leads is 'Leads capturados via form gate dos tutoriais públicos (tutoriais.midwestengenharia.com.br)';
