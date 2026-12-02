# Minhas Finanças

App de celular, numa página só, para acompanhar finanças pessoais em cima de planilhas do Google Sheets:

- quanto o mês fecha e o saldo dia a dia, com os dias de pagamento (16 e 30) marcados;
- limites do mês para mercado, gasolina e lazer, abatidos pelos gastos lançados;
- botão de novo gasto (na hora ou no cartão, que entra na fatura do mês seguinte);
- contas a pagar com um toque para marcar como paga, e edição de valores (só do mês ou de todo mês);
- empréstimos e metas com barra de progresso.

## Como funciona

É uma página estática servida pelo GitHub Pages. O login é feito com a conta Google (Google Identity Services), e o app lê e grava direto nas planilhas pela Google Sheets API. Não existe servidor: o ID do cliente e os links das planilhas ficam salvos só no navegador de quem usa, e o acesso dura enquanto a sessão do Google estiver ativa.

O app espera planilhas no modelo usado neste projeto: uma aba por mês (`Dez-26`, `Jan-27`…), mais as abas `Plano`, `Dívidas`, `Metas` e `Ajustes`.

## Configurar (uma vez)

1. Em [console.cloud.google.com](https://console.cloud.google.com), crie um projeto.
2. Em **APIs e serviços > Biblioteca**, ative a **Google Sheets API**.
3. Em **Tela de consentimento OAuth**, escolha **Externo**, preencha o nome do app e o seu e-mail e, em **Usuários de teste**, adicione a conta Google dona das planilhas.
4. Em **Credenciais > Criar credenciais > ID do cliente OAuth**, escolha **Aplicativo da Web** e, em **Origens JavaScript autorizadas**, coloque `https://denyell1.github.io` (e `http://localhost:8000` para testar no computador).
5. Abra o app, toque na engrenagem e cole o ID do cliente e os links das planilhas.

## Rodar no computador

```bash
python3 -m http.server 8000
```

Depois abra `http://localhost:8000`.
