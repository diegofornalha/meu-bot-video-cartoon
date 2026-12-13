#!/bin/sh
# Para a página. Nunca apaga projetos/ nem gostos/.
DADOS=${MODULO_DADOS:-${MEU_BOT_VIDEO_DADOS:-$HOME/.local/share/meu-bot-video}}
PORTA=${PORTA_DE_TESTE:-8865}
PIDF="$DADOS/server.pid"
[ -f "$PIDF" ] && kill "$(cat "$PIDF")" 2>/dev/null || true
rm -f "$PIDF"
kill $(lsof -tiTCP:"$PORTA" -sTCP:LISTEN) 2>/dev/null || true
echo "estudio=parado"
