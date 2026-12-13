# Como contribuir

Obrigado por querer melhorar o Vídeo cartoon. PR de qualquer pessoa é bem-vinda, inclusive de fork.

## Antes de abrir a PR

1. Rode `sh ferramentas/checar.sh`. Tem de terminar em `erros: 0`. Ele não mexe no seu Estúdio: a instalação de teste
   usa uma porta livre e uma pasta temporária.
2. Mudança que chega a quem usa sobe a `versao` no `modulos.json` e ganha a seção da mesma versão no topo do
   `CHANGELOG.md`, em linguagem de quem usa: `z` para correção, `y` para coisa nova, `x` para o que quebra dado ou uso
   antigo.
3. Teste à mão numa porta de teste (veja "Rodar pelo terminal" no README) e, se mudou um motor, rode `sh ferramentas/conferir-motor.sh <slug>` e gere um vídeo curto.

## As regras do módulo

- A página só escuta em `127.0.0.1` e, com `MODULO_PAGINA_TOKEN`, recusa pedido sem o token. Não carrega nada de fora.
- Os dados ficam em `~/.local/share/meu-bot-video` (projetos, gostos, motores e `.venv`). Não mude esse caminho: os projetos de quem já usa estão lá.
  O `desinstalar.sh` nunca apaga dados.
- Os scripts rodam em `sh` no macOS e no Linux. Nada de caminho de uma pessoa (`/Users/<nome>`): use variável com padrão.
- Nenhum segredo, token ou dado pessoal no código, nos exemplos ou no histórico.
- Código, fonte ou imagem de terceiros entra só com licença livre para uso comercial, com o texto da licença e o
  crédito no `CREDITS` do motor. Música e efeitos só com licença livre para uso comercial; o lemo-opuscar, o kit e a
  biblioteca de música ficam fora do repositório.
- Texto para quem usa em português do Brasil, curto e sem jargão. Erro de comando externo vira frase para a pessoa.

## Como a PR entra

PR de fork passa pelo workflow **Testes** (só leitura, sem segredos) e quem é do repositório mescla depois de olhar.
PR de quem é do repositório entra sozinha pelo workflow **Entrar**, como descrito no README.

Ao contribuir, você concorda que o seu código seja publicado sob a [licença MIT](LICENSE).
