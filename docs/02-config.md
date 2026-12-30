## Pré-requisitos

- Uma **conta na ShardCloud**
- Uma assinatura do **Claude** e/ou do **ChatGPT**, ou uma chave de API

## 1. Deploy do template

Nenhum banco de dados é anexado. O app usa **2 GB** de memória e guarda tudo em
`/app`.

| Variável        | Descrição                                                                  |
| --------------- | -------------------------------------------------------------------------- |
| `PUBLIC_ORIGIN` | Já vem como `{DOMAIN}`, preenchida com a URL pública do app. Usada no link de pareamento. Se você usar um domínio próprio, troque por ele (com `https://`) e reinicie |

## 2. Primeira inicialização

No primeiro start o app baixa o T3 Code (cerca de 200 MB). Leva alguns minutos e
só acontece uma vez.

## 3. Parear o navegador

1. Nos logs do app, procure a linha `Pair URL:` no fim, com o endereço do seu app
2. Abra o link no navegador

O link vale **uma vez**, por **30 minutos**. Os logs mostram antes um outro link,
com um endereço interno `http://...`: ele não funciona fora do app, ignore.

Se o link expirar, reinicie o app para gerar outro. Para conectar outro aparelho,
crie um link em **Settings → Sharing & access**, onde você também vê e remove os
aparelhos conectados.

## 4. Entrar no Claude e no Codex

Na tela **Set up your agents**, clique em **Set up** só no agente que você usa. O
T3 Code instala o programa, o que pode levar alguns minutos, e abre o login:

- **Claude**: entre na página que abrir, copie o código e cole no T3 Code.
- **Codex**: digite na página da OpenAI o código que o T3 Code mostrar. O login
  por código precisa estar ativado nas configurações de segurança do ChatGPT.

Os logins continuam valendo depois de reiniciar o app.

## 5. Projetos

Clone um repositório ou crie um projeto pela interface. Use a pasta
`/app/projects`, que já é a inicial, para não misturar com os arquivos do
template.

No modo **Full access** o agente roda comandos sem perguntar. Ele fica limitado a
este app, mas pode apagar arquivos e usar as contas em que você entrou: suba o
código para o GitHub com frequência.

## 6. Backup e atualização

- Conversas, logins e projetos ficam em `/app` e entram no backup do app.
- Para atualizar o T3 Code, troque a versão do `t3` no `package.json` e reinicie.
  Faça um backup antes: as conversas podem não abrir em uma versão mais antiga.

## Referências

- [Documentação do T3 Code](https://github.com/pingdotgg/t3code/tree/main/docs/user)
- [Repositório original](https://github.com/pingdotgg/t3code)
