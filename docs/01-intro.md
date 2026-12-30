## O que é este template?

**T3 Code** é um painel de código aberto para agentes de programação: você usa o
Claude Code, o Codex e outros pelo navegador ou pelo celular, com a **sua**
assinatura, enquanto eles trabalham na nuvem. Este template implanta o T3 Code
**0.1.18** na ShardCloud como um app **Node.js**, sem banco de dados anexado.

## O que o T3 Code faz?

- Roda Claude Code, Codex, Antigravity, OpenCode e outros em um lugar só
- Continua trabalhando com o seu computador desligado
- Mostra as mudanças no código e faz commit, push e pull request
- Tem terminal no navegador e apps para iOS e Android

### Fluxo básico de uso

```
Deploy do template → Abrir o link de pareamento que aparece nos logs
                                    ↓
               Instalar e entrar no Claude, no Codex ou nos dois
                                    ↓
                  Adicionar um projeto e pedir o trabalho
```

## Importante: exposição pública

Este template expõe o T3 Code publicamente, protegido por **pareamento**: cada
navegador ou celular precisa de um link de uso único para entrar. Quem entra
controla os agentes, os arquivos e o terminal do app, então trate o link de
pareamento e cada sessão como uma senha de root.

Os logins do Claude e do Codex ficam em `/app/.claude` e `/app/.codex`. Quem tem
acesso aos arquivos do app, incluindo backups, tem acesso a eles.

## Limitações

- **O T3 Code está no começo** (versão 0.1) e muda rápido.
- O app tem o limite de CPU e memória do plano. Vários agentes ao mesmo tempo,
  ou projetos grandes, pedem mais de 2 GB.

## Estrutura do projeto

```
t3code/
├── package.json          ← Declara a versão do T3 Code
├── install.sh            ← Baixa o T3 Code (1ª vez)
├── start.sh              ← Configura o ambiente, inicia e mostra o link de pareamento
├── .shardcloud           ← Config de deploy da ShardCloud
└── docs/
    ├── _manifest.json
    ├── 01-intro.md       ← Esta página
    └── 02-config.md      ← Configuração
```

## Próximos passos

1. **[Configurar o app](02-config.md)**: pareamento, login nos agentes e projetos
