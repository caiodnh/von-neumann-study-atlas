#!/usr/bin/env bash
# ============================================================
# setup-carol.sh — the study atlas, on your machine.
#
# Run it:  bash setup-carol.sh
# It walks you through: Node.js → git → clone → npm install → dev server.
# It is safe to re-run: every step is skipped if already done.
# Have your LLM nearby and show it anything you don't understand.
# ============================================================

set -u

REPO_URL="https://github.com/SEU-USUARIO/von-neumann-study-atlas.git"
CLONE_DIR="von-neumann-study-atlas"

hr() { printf '\n\033[1;33m──────────────────────────────────────────────\033[0m\n\n'; }
say() { printf '\033[1m%s\033[0m\n' "$*"; }
ok()  { printf '  \033[0;32m✓\033[0m %s\n' "$*"; }
warn(){ printf '  \033[0;33m▶\033[0m %s\n' "$*"; }

hr
say "🌟 VON NEUMANN ALGEBRAS — A STUDY ATLAS"
say "   Instalação guiada, passo a passo."
printf '\n   Em cada passo: se já estiver feito, o script pula.\n'
printf '   Se algo falhar, mostre a mensagem para a sua LLM.\n'

# ------------------------------------------------------------
# Step 1 — Node.js (18+)
# ------------------------------------------------------------
hr
say "Passo 1 de 4 — Node.js"

NEED_NODE=1
if command -v node >/dev/null 2>&1; then
  NODE_MAJOR="$(node --version | sed 's/^v\([0-9]*\).*/\1/')"
  if [ "$NODE_MAJOR" -ge 18 ] 2>/dev/null; then
    ok "Node $(node --version) já instalado."
    NEED_NODE=0
  else
    warn "Node encontrado mas antigo ($(node --version)). Precisa ser ≥ 18."
  fi
fi

if [ "$NEED_NODE" -eq 1 ]; then
  warn "Instalando Node via nvm (Node Version Manager)…"
  printf '   Página oficial: https://nodejs.org\n\n'
  if ! command -v curl >/dev/null 2>&1; then
    warn "curl não encontrado. Instale primeiro (ex.: sudo pacman -S curl) e rode de novo."
    exit 1
  fi
  curl -o- https://raw.githubusercontent.com/nvm-sh/nvm/master/install.sh | bash \
    || { warn "Falhou a instalação do nvm — mostre o erro para a sua LLM."; exit 1; }
  export NVM_DIR="$HOME/.nvm"
  . "$NVM_DIR/nvm.sh" 2>/dev/null || . "$HOME/.nvm/nvm.sh"
  nvm install --lts \
    || { warn "Falhou instalar o Node — mostre o erro para a sua LLM."; exit 1; }
  ok "Node $(node --version) instalado."
  warn "Importante: abra um terminal novo antes de usar 'node' fora deste script."
fi

# ------------------------------------------------------------
# Step 2 — git
# ------------------------------------------------------------
hr
say "Passo 2 de 4 — git"

if command -v git >/dev/null 2>&1; then
  ok "git $(git --version | sed 's/^git version //') já instalado."
else
  warn "git não encontrado."
  printf '   Instale com o gerenciador do seu sistema, ex.:\n'
  printf '     Linux (Arch/Manjaro):  sudo pacman -S git\n'
  printf '     Linux (Ubuntu/Debian): sudo apt install git\n'
  printf '     macOS:                 xcode-select --install\n'
  printf '     Windows:               https://git-scm.com/download/win\n\n'
  printf '   Depois rode este script de novo.\n'
  exit 1
fi

# git identity (needed to commit; only set locally if missing)
if ! git config --global user.name >/dev/null 2>&1; then
  printf '\n'
  read -r -p "  Seu nome para o git (ex.: Carol): " GIT_NAME
  git config --global user.name "$GIT_NAME"
  ok "git user.name definido."
fi
if ! git config --global user.email >/dev/null 2>&1; then
  printf '\n'
  read -r -p "  Seu email para o git (pode ser o do GitHub): " GIT_EMAIL
  git config --global user.email "$GIT_EMAIL"
  ok "git user.email definido."
fi

# ------------------------------------------------------------
# Step 3 — clone
# ------------------------------------------------------------
hr
say "Passo 3 de 4 — clonar o repositório"

if [ -d "$CLONE_DIR/.git" ]; then
  ok "Diretório '$CLONE_DIR' já existe e é um clone — pulando."
  cd "$CLONE_DIR" || exit 1
else
  if [ -n "${GITHUB_TOKEN:-}" ]; then
    git clone "https://${GITHUB_TOKEN}@${REPO_URL#https://}" \
      || { warn "Falhou o clone — mostre o erro para a sua LLM."; exit 1; }
  else
    warn "Vou clonar de: $REPO_URL"
    printf '   (Se pedir usuário/senha: o usuário é o seu login do GitHub;\n'
    printf '    a senha é um Personal Access Token — peça ao dono do repo ou\n'
    printf '    gere em https://github.com/settings/tokens — com permissão "repo".)\n\n'
    git clone "$REPO_URL" \
      || { warn "Falhou o clone — mostre o erro para a sua LLM."; exit 1; }
  fi
  ok "Clonado."
  cd "$CLONE_DIR" || exit 1
fi

# ------------------------------------------------------------
# Step 4 — npm install + dev server
# ------------------------------------------------------------
hr
say "Passo 4 de 4 — instalar dependências e subir o site"

if [ -d node_modules ]; then
  ok "node_modules já existe — pulando npm install."
else
  npm install \
    || { warn "Falhou o npm install — mostre o erro para a sua LLM."; exit 1; }
  ok "Dependências instaladas."
fi

hr
say "🚀 Subindo o site em modo de desenvolvimento…"
printf '\n   Quando aparecer "Local http://localhost:4321/", abra esse\n'
printf '   endereço no navegador. Para PARAR o servidor: Ctrl+C.\n\n'
printf '\033[1;33m   (O servidor ocupa este terminal; o site vive enquanto ele rodar.)\033[0m\n\n'

if command -v xdg-open >/dev/null 2>&1; then
  ( sleep 4 && xdg-open http://localhost:4321 >/dev/null 2>&1 ) &
elif command -v open >/dev/null 2>&1; then
  ( sleep 4 && open http://localhost:4321 >/dev/null 2>&1 ) &
fi

npm run dev
