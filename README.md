# Rango — app de calorias

App de contagem de calorias, água e peso, com cardápios por objetivo baseados em estudos.

- **Front:** `index.html` (HTML/CSS/JS puro, sem build) — publicado na Vercel
- **Banco e login:** Supabase (e-mail e senha). Cada usuário só vê os próprios dados (RLS). Estrutura em `supabase.sql`.
- A chave no código é a *publishable key* do Supabase — ela é pública por design; a segurança vem das regras RLS.

Toda alteração deve funcionar no celular e no computador.
