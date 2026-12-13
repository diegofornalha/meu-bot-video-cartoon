# meu-bot-video-cartoon

O **Vídeo cartoon** do [meu-bot](https://github.com/diegofornalha/meu-bot): vídeos curtos de divulgação em estilo cartoon
3D (e nos outros estilos do catálogo), da ideia ao MP4: ideia, história, roteiro, som e render, parando para pedir o seu OK em cada
etapa. O jeito é o do meu-bot: **você escreve uma frase, o agente faz o trabalho**, e nada segue sem o seu OK. Cada
avaliação sua vai para a memória de gostos, que o agente lê antes de propor qualquer coisa: o vídeo melhora com o tempo.

Módulo `video-cartoon`, página **Estúdio de vídeo** em `127.0.0.1:8865`. Antes morava na raiz do
[meu-bot-video](https://github.com/diegofornalha/meu-bot-video) (`modulo/`, `pagina/`, `estilos/`, `gostos/`…); o histórico
veio junto. Os outros Estúdios têm repositório próprio: [tela](https://github.com/diegofornalha/meu-bot-video-tela),
[generativo](https://github.com/diegofornalha/meu-bot-video-generativo),
[folhas](https://github.com/diegofornalha/meu-bot-video-folhas), [cinema](https://github.com/diegofornalha/meu-bot-video-cinema),
[fantasia](https://github.com/diegofornalha/meu-bot-video-fantasia) e
[colagem](https://github.com/diegofornalha/meu-bot-video-colagem).

## Instalar colando o link

1. No meu-bot, abra **Módulos › Meus módulos › Importar pelo link**.
2. Cole `https://github.com/diegofornalha/meu-bot-video-cartoon`.
3. Confira a prévia (nome, descrição, requisitos, porta 8865, versão e commit) e clique em **Instalar**.
4. Abra o **Estúdio de vídeo** e escreva sobre o que é o vídeo.

**Atualizar** baixa de novo e mostra o commit novo antes de trocar. **Remover** para a página e apaga a cópia. Projetos,
gostos e motores montados ficam em `~/.local/share/meu-bot-video`, a mesma pasta de quando o módulo vinha no
meu-bot-video, então nada se perde ao trocar de um para o outro.

Requisitos: Claude Code, Node e, nos caminhos do `config.json`, o renderizador
[lemo-opuscar](https://github.com/lemomo-ai/lemo-opuscar) (`lemo`), o kit de verificação ricksclips-style (`kit`) e a
biblioteca de música (`musicas`, a do huashu-motion). Nenhum deles vem neste repositório. Opcionais: a trilha gerada
(`viralstick`) e a narração-guia Kokoro (`kokoro`). Na primeira vez o instalador prepara o Python do render (numpy, scipy,
soundfile e OpenCV, em `<dados>/.venv`, com `uv` ou `python3`).

## Rodar pelo terminal

```sh
git clone https://github.com/diegofornalha/meu-bot-video-cartoon
cd meu-bot-video-cartoon
sh modulo/instalar.sh          # sobe o Estúdio em http://127.0.0.1:8865
sh modulo/testar.sh            # termina em teste=ok
sh modulo/desinstalar.sh       # para a página; nunca apaga dados
```

Neste Mac também dá para abrir com duplo clique em `abrir-estudio.command` (sobe a página em 8865 e abre como app).

Sem `MODULO_PAGINA_TOKEN` a página abre sem token (só em `127.0.0.1`). Para testar sem tocar no Estúdio de verdade nem
nos seus projetos, use outra porta e outra pasta de dados (o `testar.sh` só diz `teste=ok` com o Python do render
preparado; `CARTOON_SEM_BAIXAR=1` pula esse preparo):

```sh
D=$(mktemp -d); echo tokenDeTeste > "$D/pagina.token"
export MODULO_DIR="$D" MODULO_PAGINA_TOKEN="$D/pagina.token" MODULO_OPCOES="$D/opcoes.json" MODULO_DADOS="$D/dados" PORTA_DE_TESTE=8897
sh modulo/instalar.sh
open "http://127.0.0.1:8897/?token=tokenDeTeste"
sh modulo/testar.sh
sh modulo/desinstalar.sh
```

| Variável | Padrão | Para quê |
|---|---|---|
| `MODULO_DADOS` ou `MEU_BOT_VIDEO_DADOS` | `~/.local/share/meu-bot-video` | onde ficam projetos, gostos, motores montados e o `.venv` |
| `MODULO_PAGINA_TOKEN` | nenhum | arquivo com o token que a página exige |
| `MODULO_OPCOES` | `~/.local/share/meu-bot/modulos/video-cartoon/opcoes.json` | as opções salvas no app |
| `PORTA_DE_TESTE` | `8865` | outra porta, para testar ao lado do Estúdio de verdade |
| `CARTOON_SEM_BAIXAR` | vazio | `1` não prepara o Python do render ao ligar |
| `MONTAGEM_PARALELA`, `MONTAGENS_SIMULTANEAS` | opções do módulo | veja "Montagem do motor" abaixo |

## O que tem aqui
```
modulos.json          a ficha do módulo (um só), a que o meu-bot lê na prévia
config.json           caminhos padrão: lemo-opuscar, kit, música, entregas, trilha gerada, Kokoro
modulo/               instalar.sh, desinstalar.sh e testar.sh (o contrato do meu-bot)
pagina/server.mjs     o Estúdio (Node sem dependências); chama o Claude Code deste Mac em modo não interativo
pagina/ui/            a interface (tokens de cor do app meu-bot, claro e escuro)
gostos/               a semente da memória de gostos (GOSTOS.md, elenco); a de verdade fica nos dados
estilos/              catálogo, contrato, biblioteca comum (lib/) e motores (estilos/motores/cartoon-3d = o motor nascido da v12)
estruturas/           as estruturas de história (jornada do herói, mistério…)
projetos/             vazio: os projetos ficam nos dados
docs/produto.md       fatos do produto (de agentesgrok.com): o agente não inventa nada além disto
docs/repos.md         qual repositório usar em cada etapa, avaliado ao longo do tempo
ferramentas/          checar.sh (a prova), conferir-minutagem.mjs, conferir-motor.sh e entrar.mjs
tests/                o contrato com o meu-bot e uma instalação de verdade numa porta livre
CHANGELOG.md          o que mudou em cada versão
```

## Versões
`x.y.z` em três lugares sempre iguais: `versao` no `modulos.json` (é por ela que o app mostra **Atualizar**), a seção de
cima do `CHANGELOG.md` e a marca `video-cartoon-v<versão>` no git (criada sozinha ao mesclar). As marcas antigas
`v<versão>` vieram do meu-bot-video. Mudança que chega a quem usa sobe a versão no mesmo commit, em linguagem de quem
usa: `z` para correção, `y` para coisa nova, `x` para o que quebra projeto ou motor antigo. O que está na `main` é o que o
app baixa.

## PR entra sozinha

Como no meu-bot: PR de quem é do repositório entra na `main` sem ninguém apertar botão.

- **Testes** (`testes.yml`) roda o `ferramentas/checar.sh` em toda PR, inclusive de fork, só com leitura e sem segredo.
- **Revisão Claude** (`revisao-pr.yml`) comenta a PR quando ela abre (precisa do segredo `CLAUDE_CODE_OAUTH_TOKEN`).
- **Entrar** (`entrar.yml` + `ferramentas/entrar.mjs`) junta a PR com a `main`, roda a checagem e, passando, mescla e
  cria a marca da versão.
- **Segura a PR:** rascunho, rótulo `nao-mesclar`, "NÃO MESCLAR" no título, conversa da revisão sem resolver, conflito
  ou checagem falhando. PR de fork e PR que mexe em `.github/workflows` entram à mão.

## Onde ficam os dados
Tudo o que é seu ou é gerado mora **fora do repositório**, em `~/.local/share/meu-bot-video` (ou `MEU_BOT_VIDEO_DADOS`):
`projetos/`, `gostos/`, `motores/` (os motores de estilo montados) e `.venv` (o Python do render). O app meu-bot baixa
este repositório para uma pasta dele e pode baixar de novo; com os dados fora, isso nunca apaga trabalho. Na primeira
subida a pasta nasce com o `projetos/`, o `gostos/` e os `estilos/motores/` que vêm no repositório; motor novo do
repositório entra a cada subida, sem sobrescrever o que já está lá. O `modulo/instalar.sh` cria o `.venv` se faltar.

## Pipeline
0. **Estilo** — modo *Escolha* (o agente sugere 3 a partir dos gostos, sem repetir os 3 últimos; grade com os 97 estilos) ou modo
   *Aleatório* (sorteio, com opção "só prontos"). Estilo ainda não montado: o agente monta o motor vertical dele **uma vez**
   (`estilos/motores/<slug>/`, contrato em `estilos/CONTRATO.md`, ~30 min, em segundo plano) e o servidor confere (quadros, som,
   render de teste no `qa_motion.py`) antes de marcar pronto. Daí em diante esse estilo gera vídeo em ~2 min.
1. **Ideia e história** — 3 histórias a partir da frase, do estilo e dos gostos; você avalia e escolhe.
2. **Roteiro** — a história vira o `roteiro.json` do motor do estilo; você revisa, muda os segundos de cada cena (minutagem; "Ajustar ao alvo"
   leva o total para a duração alvo do módulo) e aprova. Motor sem `minutagem` no `estilo.json` mostra os tempos sem deixar mexer.
3. **Áudio** (opcional) — escolha a trilha da dor e a da virada e ouça o som do vídeo (trilha + efeitos, em segundos, sem render), com as cenas
   marcadas na régua. Dá para gerar o vídeo sem passar por aqui. **Narração** (opcional, só nos estilos com minutagem): voz local
   (Kokoro, neste Mac, sem conta; "Preparar a voz local" baixa ~350 MB uma vez), uma fala por cena, escrita pelo agente e
   editável. A fala é gravada antes do som: a cena dura pelo menos a fala dela, e a trilha abaixa 9 dB sob a voz. O reconhecimento
   de fala confere cada gravação e avisa quando entende outra coisa. Outro provedor de voz entra em `pagina/voz.mjs` (`PROVEDORES`).
4. **Render** · 5. **Verificação** (`qa_motion.py` do kit ricksclips-style) · 6. **Entrega** (vídeo no app + cópia em `entregas/`).

Catálogo: `node estilos/catalogo.mjs` (refaz `estilos/catalogo.json` a partir do lemo-opuscar).

## Montagem do motor: um agente ou vários ao mesmo tempo
Por padrão um agente monta o motor inteiro. Com `MONTAGEM_PARALELA=1` (variável de ambiente do `pagina/server.mjs`) a montagem
vira: **planta** (um arquiteto combina os tempos, o som e os módulos em `planta.json`) → **agentes ao mesmo tempo** (um ou dois
visuais e um do som, cada um só nos arquivos dele) → **integrador** (junta, confere o conjunto). Nos dois modos o agente roda a
conferência completa antes de terminar (`ferramentas/conferir-motor.sh <slug> --video`), e o `montagem.log` e a linha "MOTOR pronto"
do `server.log` mostram os minutos de cada etapa, para comparar um modo com o outro. Formato da planta: `estilos/CONTRATO.md`.

**Quantas montagens ao mesmo tempo:** até `MONTAGENS_SIMULTANEAS` (opção do módulo, padrão 2, de 1 a 3; a variável de ambiente de
mesmo nome vence). O cenário de um vídeo conta como uma montagem. Quem não cabe espera na fila, em ordem de chegada; a fila fica em
`<dados>/motores/fila.json` e volta sozinha depois de um reinício da página. O render pesado é sempre um por vez, venha do vídeo ou
do render de teste da conferência (`naVezDoRender` em `pagina/server.mjs`). A parte pura da fila está em `pagina/vagas.mjs`
(testes: `node --test pagina/*.test.mjs`).

## Estilos do Grok Bot (Vetor Flat) — adicionados em 25/11/2026
- `estilos/motores/vetor-flat/` (sem ATO, "Rafael Contra o Relógio") e `estilos/motores/vetor-flat-atos/` (com ATO e barra das 9 etapas,
  "O Cavaleiro e o Dragão"): motores no formato do `CONTRATO.md`, já no catálogo (99 estilos). Ainda `pronto: false`: quadros e som passam,
  mas o `qa_motion` reprova (câmera parada); detalhes no `conferencia` de cada `estilo.json`.
- `estilos/grok/`: gosto do estilo (`gosto-vetor-flat.json`: paleta, elenco, texto, som, modos com/sem ATO), roteiros dos vídeos feitos,
  10 roteiros narrados de 60 s, código original e folhas de quadros (os MP4 e as cenas realistas ficaram só no Mac de origem, fora do git). Comece por `estilos/grok/LEIA-ME.md`.
- `estilos/catalogo.mjs` agora mantém no catálogo os motores próprios que têm um bloco `"catalogo"` no `estilo.json`.

## Ferramentas (só leitura, não mudam nada)
- `node ferramentas/conferir-minutagem.mjs <slug>` — para motor com minutagem: em 4 roteiros (padrão, mínimo, máximo, opcionais desligadas), a duração do servidor, do desenho e do som tem de ser a mesma, e cada marca tem de cair no mesmo quadro no desenho e no som. `--quadros <pasta>` tira quadros de cada cena.
- `sh ferramentas/checar.sh` — a prova do repositório: sintaxe do JS, do sh e do Python, JSONs, motores completos, versão e testes; termina em `erros: 0`. `CHECAR_MINUTAGEM=1` roda também a conferência de minutagem (precisa do lemo-opuscar e do Chrome; ~1 min por motor).
- `sh ferramentas/conferir-motor.sh <slug> [--video | --qa arquivo.mp4]` — a mesma conferência do servidor, sem marcar `pronto`.

## Licença e terceiros

Código do módulo: [MIT](LICENSE). O que veio de terceiros mantém a licença e o crédito ao lado, no `CREDITS` de cada
motor e nos arquivos de licença:

- **Código adaptado do [lemo-opuscar](https://github.com/lemomo-ai/lemo-opuscar)** (MIT, © 2026 SecondFirst Pty Ltd,
  LemoLab) nos motores archive-lighttable, art-deco, assembly-line-diagram, blueprint, brick-toy, crayon-book, game-show
  e neon-tubes (veja o `CREDITS` de cada um). O lemo-opuscar em si não vem aqui: ele é o renderizador, instalado à parte.
- **three.js** (MIT) em `estilos/motores/cartoon-3d/vendor` e `estilos/motores/brick-toy/vendor` (`THREE-LICENSE`);
  **flubber** (MIT, Noah Veltman) nos motores vetor-flat (`FLUBBER-LICENSE`).
- **Fontes** (SIL Open Font License 1.1), com o texto da licença em `fonts/` de cada motor.
- **Poly Haven** (CC0): a madeira, o jogo de chá e a luminária do brick-toy.
- **Música:** nenhuma faixa vem no repositório. O Estúdio usa a biblioteca local do huashu-motion (licença livre, fora
  do repositório) ou trilha gerada; os efeitos são sintetizados em numpy (`mix.py` de cada motor), e as `trilha.flac`
  dos motores vetor-flat são síntese procedural.

Como contribuir: [CONTRIBUTING.md](CONTRIBUTING.md).
