#!/bin/sh
# Sobe a página do Estúdio só em 127.0.0.1:8865 (contrato da "pagina" no modulos.json do meu-bot).
# MODULO_DIR = pasta do módulo; MODULO_PAGINA_TOKEN = arquivo com o token (o serviço recusa pedido sem ele).
# Os dados (projetos, gostos, motores montados, .venv) ficam em MEU_BOT_VIDEO_DADOS (padrão ~/.local/share/meu-bot-video),
# fora do repositório: baixar o módulo de novo não apaga nada.
# MODULO_DADOS, se vier, vale no lugar de MEU_BOT_VIDEO_DADOS. Para testar sem mexer no Estúdio de verdade:
# PORTA_DE_TESTE=8892 (outra porta) e CARTOON_SEM_BAIXAR=1 (não prepara o Python do render agora).
set -e
DIR=$(cd "$(dirname "$0")/.." && pwd)
export PATH="$HOME/.local/bin:/opt/homebrew/bin:/usr/local/bin:$PATH"
DADOS=${MODULO_DADOS:-${MEU_BOT_VIDEO_DADOS:-$HOME/.local/share/meu-bot-video}}
export MEU_BOT_VIDEO_DADOS="$DADOS"
PORTA=${PORTA_DE_TESTE:-8865}; export PORTA
mkdir -p "$DADOS"
# Python do render e da verificação (numpy, scipy, soundfile, OpenCV): cria o .venv dos dados se não houver nenhum.
if [ -z "${CARTOON_SEM_BAIXAR:-}" ] && [ ! -x "$DADOS/.venv/bin/python" ] && [ ! -x "$DIR/.venv/bin/python" ]; then
  echo "preparando o Python do render (uma vez, pode levar um minuto)…"
  if command -v uv >/dev/null 2>&1; then
    uv venv -q "$DADOS/.venv" && uv pip install -q --python "$DADOS/.venv/bin/python" numpy scipy soundfile opencv-python-headless || echo "aviso: não consegui preparar o Python do render (uv); a página sobe, o render vai falhar"
  elif command -v python3 >/dev/null 2>&1; then
    python3 -m venv "$DADOS/.venv" && "$DADOS/.venv/bin/python" -m pip install -q numpy scipy soundfile opencv-python-headless || echo "aviso: não consegui preparar o Python do render (python3); a página sobe, o render vai falhar"
  else
    echo "aviso: sem uv nem python3 neste Mac; a página sobe, o render vai falhar"
  fi
fi
# O log fica nos dados, não na pasta do módulo: dentro do app (módulo embutido) essa pasta é somente leitura.
# Vigia da página: um laço em volta do node que o sobe de novo se ele sair (erro, falta de memória), em vez de a
# página ficar fora até alguém desligar e ligar o módulo. O PID do laço fica em $DADOS/server.pid: o instalador e o
# desinstalador param o laço antes da página, senão ele subiria uma página velha por cima da nova.
PIDF="$DADOS/server.pid"
[ -f "$PIDF" ] && kill "$(cat "$PIDF")" 2>/dev/null || true
kill $(lsof -tiTCP:"$PORTA" -sTCP:LISTEN) 2>/dev/null || true
nohup sh -c 'echo $$ >"$1"; while :; do node "$2"; echo "[vigia] a página saiu (código $?); volta em 3 s"; sleep 3; done' vigia "$PIDF" "$DIR/pagina/server.mjs" >"$DADOS/server.log" 2>&1 &
echo "estudio=no-ar porta=$PORTA"
