#!/usr/bin/env bash
# setup-lab.sh — prepara a Kali para o laboratório UC01490 (correr UMA vez)
set -euo pipefail

RED=$'\e[31m'; GRN=$'\e[32m'; YEL=$'\e[33m'; CLR=$'\e[0m'
ok(){ echo "${GRN}✓${CLR} $*"; }
warn(){ echo "${YEL}!${CLR} $*"; }

REPO="$(cd "$(dirname "$(readlink -f "$0")")" && pwd)"

echo "== Preparação do laboratório UC01490 =="

# 1. Docker
if ! command -v docker >/dev/null 2>&1; then
  warn "Docker não encontrado. A instalar (pede a password de sudo)..."
  sudo apt-get update
  sudo apt-get install -y docker.io
else
  ok "Docker já instalado."
fi

# Compose: na Kali/Debian o nome do pacote varia. Tenta o plugin v2 (docker compose),
# e se não existir cai para o docker-compose clássico (hífen).
if docker compose version >/dev/null 2>&1; then
  ok "Docker Compose (plugin v2) disponível."
elif command -v docker-compose >/dev/null 2>&1; then
  ok "docker-compose (clássico) disponível."
else
  warn "A instalar o Docker Compose..."
  sudo apt-get install -y docker-compose-v2 2>/dev/null \
    || sudo apt-get install -y docker-compose \
    || warn "Não consegui instalar o compose automaticamente — instala à mão: sudo apt install docker-compose"
fi

# 2. Utilizador no grupo docker (evita sudo em cada comando)
NEED_RELOGIN=0
if ! id -nG "$USER" | grep -qw docker; then
  warn "A adicionar '$USER' ao grupo docker..."
  sudo usermod -aG docker "$USER"
  NEED_RELOGIN=1
else
  ok "'$USER' já está no grupo docker."
fi

# 3. Instalar o comando 'lab'
sudo ln -sf "$REPO/bin/lab" /usr/local/bin/lab
sudo chmod +x "$REPO/bin/lab"
ok "Comando 'lab' instalado."

# 4. Primeiro pull (só o módulo web, o leve) — só se o grupo já estiver ativo
if [ "$NEED_RELOGIN" -eq 0 ]; then
  if docker compose version >/dev/null 2>&1; then DC=(docker compose); else DC=(docker-compose); fi
  warn "A descarregar os alvos web (pode demorar na primeira vez)..."
  "${DC[@]}" -f "$REPO/modules/web/docker-compose.yml" pull \
    || warn "O pull falhou — corre 'lab update' quando tiveres melhor rede."
fi

echo
echo "============================================================"
if [ "$NEED_RELOGIN" -eq 1 ]; then
  echo "  QUASE PRONTO — falta UM passo:"
  echo
  echo "  TERMINA SESSÃO e volta a entrar (ou reinicia a Kali)."
  echo "  Sem isso, o Docker vai dar 'permission denied'."
  echo
  echo "  Depois de voltares a entrar:"
else
  echo "  PRONTO. Para arrancar:"
fi
echo "     lab start web      (arranca os alvos)"
echo "     lab check          (valida e dá a flag)"
echo "============================================================"
