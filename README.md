# SUBAI SURFIT — projeto 3D para Cloudflare

Recriação jogável inspirada na gravação enviada nesta conversa. O projeto usa Three.js para desenhar os personagens em blocos, os trilhos, o deserto, trens, barreiras, barris, moedas e obstáculos diretamente no navegador. Não depende de imagens, sons, fontes, APIs ou serviços externos.

## O que já está incluído

- Endless runner 3D com três faixas, câmera em terceira pessoa, corrida progressiva, pulo, deslize e troca de faixa.
- Trens coloridos, barreiras, barris, obstáculos superiores e fileiras de moedas.
- Modo Clássico e modo No Coins.
- 19 personagens, seleção de skins e desbloqueio por moedas.
- Três cenários (Deserto Sombrio, Cidade Neon e Montanha Gelada) e quatro trilhas visuais.
- Escudo temporário, HUD, pausa, fim de jogo e reinício.
- Controles por teclado, swipe e botões de toque.
- Multiplayer leve: presença online e corredores fantasmas por WebSocket.
- Criação de conta e login com nome de usuário e senha, sem e-mail.
- Senhas derivadas com PBKDF2-SHA-256 e salt aleatório; a senha original nunca é armazenada.
- Recordes, moedas, número de corridas, skins desbloqueadas e ranking gravados no Durable Object do Cloudflare.

## Requisitos

- Node.js 20.19+ ou 22.12+ recomendado.
- npm.
- Uma conta Cloudflare para publicar o Worker.

## Comandos principais

Na pasta do projeto:

```bash
npm install
npm run build
npm run deploy
```

No Windows, também há `INSTALAR.bat`, `BUILD.bat` e `PUBLICAR-CLOUDFLARE.bat`. Execute `npx wrangler login` para autorizar sua conta Cloudflare quando publicar pela primeira vez.

`npm run build` gera a pasta `dist`. `npm run deploy` compila e publica o Worker e os arquivos estáticos no Cloudflare.

## Publicar no Cloudflare pelo painel

1. Extraia o ZIP e envie a pasta para um repositório Git ou conecte seu repositório no painel Cloudflare Workers & Pages.
2. Crie um Worker usando o projeto e mantenha `wrangler.jsonc` na raiz.
3. Build command: `npm run build`.
4. Deploy command: `npx wrangler deploy` (ou use `npm run deploy`, que também executa o build).
5. Build output directory: `dist`.
6. Configure a autenticação do Wrangler no ambiente de deploy para que a publicação possa criar o Durable Object.

O binding `LOBBY`, a classe `LobbyHub` e a migração SQLite-backed do Durable Object já estão declarados em `wrangler.jsonc`. Não remova o bloco `migrations` depois da primeira publicação. O armazenamento desse Durable Object guarda as contas e os recordes; excluir ou substituir o namespace pode apagar esses dados.

## Desenvolvimento local

Frontend com Vite:

```bash
npm run dev
```

Para testar também o servidor WebSocket local, em outro terminal execute:

```bash
npm run build
npm run dev:worker
```

O Vite local usa a porta 5173 para a interface e tenta conectar o WebSocket à porta 8787. O modo `wrangler dev` testa o Worker e o Durable Object de forma mais próxima do ambiente Cloudflare.

## Contas e privacidade

- O cadastro aceita nomes de 3 a 18 caracteres: letras, números e sublinhado.
- Senhas devem ter 8 a 128 caracteres.
- Não há recuperação de senha por e-mail; sem um sistema de e-mail, perder a senha significa perder o acesso à conta.
- O ranking é público dentro do próprio jogo e exibe nome de usuário e distância recorde.
- Não use uma senha importante de outro serviço.

## Limites atuais do multiplayer

O multiplayer mostra outros usuários conectados como corredores fantasmas e transmite faixa, distância, personagem, pulo e deslize. A simulação e a colisão são executadas no navegador de cada jogador; não é um jogo competitivo com física autoritativa no servidor. A conexão e o ranking são reais, mas os corredores não compartilham um mundo físico sincronizado quadro a quadro.

## Observação sobre fidelidade

A gravação fornecida mostra seleção de personagens (como Chef, Dino, Cowboy, Gelo, Noel, Mago, Gato, Alien, Panda, Rico, Ninja e Herói) e uma corrida em trilhos com perseguição policial, trens coloridos, barreiras, barris e moedas. O jogo foi recriado a partir desses elementos visíveis, com geometria original gerada por código. Não foram extraídos modelos, texturas, código-fonte ou recursos proprietários do jogo gravado.
