# Tutoriais — Paulo Seze

Hub público de tutoriais sobre IA, automação e edição de vídeo.

🌐 **Live:** https://tutoriais.midwestengenharia.com.br

## Tutoriais publicados

- `claude-code-video-editing.html` — Edição de vídeo com Claude Code (HyperFrames + video-use)

## Stack

- HTML estático (sem build)
- Form gate de captura → Supabase MidWest (`tutorial_leads`)
- Hospedado via Coolify em `tutoriais.midwestengenharia.com.br`

## Adicionar novo tutorial

1. Cria HTML em `<slug>.html`
2. Atualiza `index.html` se quiser listagem
3. `git push` → deploy automático no Coolify

## Database

Migrations em `supabase/`. Rodar via Supabase Studio (SQL Editor) ou via API:

```bash
curl -X POST https://supabase.midwestengenharia.com.br/pg/query \
  -H "Authorization: Bearer $SUPABASE_SERVICE_ROLE_KEY" \
  -H "apikey: $SUPABASE_SERVICE_ROLE_KEY" \
  -H "Content-Type: application/json" \
  -d "{\"query\": \"$(cat supabase/001_create_tutorial_leads.sql)\"}"
```

## Tracking de origem

Use `?src=ig-claude` ou `?utm_source=instagram` no link compartilhado pra rastrear:

```
https://tutoriais.midwestengenharia.com.br/?src=ig-comment-claude
```

O valor cai no campo `source` da tabela.
