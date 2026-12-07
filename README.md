# Organizador de Finanças

App de finanças pessoais que cada pessoa configura do zero (entradas, contas fixas, parcelas, cartão, limites e metas). Os dados ficam no Supabase, e cada usuário só acessa os próprios.

## Configurar

1. No Supabase, rode `supabase/schema.sql` no SQL Editor.
2. Preencha `config.js` com a URL do projeto e a chave publicável (anon).
3. Em Authentication > URL Configuration, coloque o endereço do GitHub Pages em Site URL.
4. Ative o GitHub Pages (Settings > Pages > branch `main`, pasta raiz).

O workflow `keepalive` faz uma consulta a cada 3 dias para o projeto gratuito não ser pausado.
