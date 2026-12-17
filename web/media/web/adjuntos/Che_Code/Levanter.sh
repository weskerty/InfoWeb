#!/usr/bin/env bash
# Instala Levanter, un bot para WhatsApp, y lo deja iniciado.
# Funciona en Windows, Termux, Debian, Ubuntu y Arch Linux.
# Si ya lo tenes, lo actualiza y conserva tu configuracion.

main() {
G='\e[1;32m'; Y='\e[1;33m'; C='\e[1;36m'; M='\e[1;35m'; R='\e[1;31m'; N='\e[0m'
D=~/levanter

say() { echo -e "${G}$*${N}"; }
die() { echo -e "${R}$*${N}"; exit 1; }

ask() {
  local __var=$1 __ans=""
  if [ -t 0 ]; then
    read -r __ans
  elif [ -r /dev/tty ] && { true </dev/tty; } 2>/dev/null; then
    read -r __ans </dev/tty
  fi
  printf -v "$__var" '%s' "$__ans"
}

case "${PREFIX:-}$(uname -s)" in
  *com.termux*) S=termux ;;
  *MINGW*|*MSYS*) S=win ;;
  *) if command -v apt-get >/dev/null; then S=apt
     elif command -v pacman >/dev/null; then S=pacman
     else die "Sistema sin soporte: hace falta Windows, Termux, apt o pacman."; fi ;;
esac

root() {
  if [ $S = win ] || [ "$(id -u)" = 0 ]; then "$@"
  elif command -v sudo >/dev/null; then sudo "$@"
  else die "Falta sudo. Instalalo o corre esto como root."; fi
}

export DEBIAN_FRONTEND=noninteractive
APT_OPTS=(-y -o Dpkg::Options::=--force-confdef -o Dpkg::Options::=--force-confold)

fix_apt() {
  dpkg --configure -a </dev/null
  apt-get "${APT_OPTS[@]}" -f install </dev/null
}

node_ok() { command -v npm >/dev/null && node -e 'process.exit(process.versions.node.split(".")[0] >= 20 ? 0 : 1)' 2>/dev/null; }

dep_termux() {
  echo -e "${Y}ACEPTA LOS PERMISOS CUANDO APAREZCAN | ACCEPT PERMISSIONS WHEN THEY APPEAR${N}"
  sleep 3
  if [ ! -d ~/storage ]; then
    termux-setup-storage </dev/null
    sleep 3
  fi
  termux-wake-lock 2>/dev/null

  say "Actualizando repositorios..."
  fix_apt
  if ! { apt-get update </dev/null && apt-get "${APT_OPTS[@]}" full-upgrade </dev/null; }; then
    echo -e "${Y}Reintentando actualizacion...${N}"
    fix_apt
    apt-get update </dev/null
    apt-get "${APT_OPTS[@]}" full-upgrade </dev/null || die "Fallo la actualizacion de paquetes."
  fi

  say "Instalando dependencias..."
  PKGS=(python nodejs-lts git ffmpeg yarn build-essential pkg-config python-pip libxml2 libxslt libvips)
  if ! apt-get "${APT_OPTS[@]}" install "${PKGS[@]}" </dev/null; then
    fix_apt
    apt-get "${APT_OPTS[@]}" install "${PKGS[@]}" </dev/null || die "Fallo la instalacion de dependencias."
  fi
  pip install setuptools </dev/null || die "Fallo pip install setuptools."

  mkdir -p ~/.gyp
  [ -f ~/.gyp/include.gypi ] || echo "{ 'variables': { 'android_ndk_path': '' } }" > ~/.gyp/include.gypi
  export GYP_DEFINES="android_ndk_path=''"
}

dep_apt() {
  say "Instalando dependencias..."
  root apt-get update </dev/null || die "Fallo la actualizacion de repositorios."
  root apt-get "${APT_OPTS[@]}" install git ffmpeg curl ca-certificates build-essential python3 python3-setuptools pkg-config </dev/null || die "Fallo la instalacion de dependencias."
  if ! node_ok; then
    say "Instalando Node.js 24..."
    local f
    f=$(mktemp)
    curl -fsSL https://deb.nodesource.com/setup_24.x -o "$f" && root bash "$f" </dev/null && root apt-get "${APT_OPTS[@]}" install nodejs </dev/null
    rm -f "$f"
    node_ok || die "Fallo la instalacion de Node.js."
  fi
}

dep_pacman() {
  say "Instalando dependencias..."
  root pacman -Syu --needed --noconfirm git ffmpeg base-devel python python-setuptools nodejs npm </dev/null || die "Fallo la instalacion de dependencias."
  node_ok || die "Levanter necesita Node.js 20 o mas nuevo."
}

ruta_win() {
  PATH="$PATH:$(cygpath -p -u "$(powershell -NoProfile -c "[Environment]::GetEnvironmentVariable('Path','Machine')+';'+[Environment]::GetEnvironmentVariable('Path','User')" | tr -d '\r')")"
}

wg() {
  winget install -e --id "$1" --silent --disable-interactivity --accept-source-agreements --accept-package-agreements </dev/null
  ruta_win
}

dep_win() {
  say "Instalando dependencias..."
  ruta_win
  command -v ffmpeg >/dev/null || wg Gyan.FFmpeg
  command -v ffmpeg >/dev/null || die "Fallo la instalacion de FFmpeg."
  node_ok || wg OpenJS.NodeJS.LTS
  node_ok || die "Fallo la instalacion de Node.js."
}

echo -e "${C}┌─────────────────────────────────┐${N}"
echo -e "${C}│ 🚀 Levanter Installer           │${N}"
echo -e "${C}└─────────────────────────────────┘${N}"

[ -e "$D" ] && [ ! -d "$D/.git" ] && die "Ya existe $D y no es Levanter. Movela o borrala y proba de nuevo."

dep_$S
command -v yarn >/dev/null || root npm install -g yarn </dev/null || die "Fallo la instalacion de yarn."
if [ $S = win ]; then
  ruta_win
  yarn() { yarn.cmd "$@"; }
  yarn config set network-concurrency 1 </dev/null >/dev/null
fi

say "Descargando Levanter..."
if [ -d "$D/.git" ]; then
  git -C "$D" pull --ff-only </dev/null || echo -e "${Y}No se pudo actualizar, sigo con la version que tenes.${N}"
else
  git clone https://github.com/lyfe00011/levanter.git "$D" </dev/null || die "Fallo la descarga de Levanter."
fi
cd "$D" || exit 1

say "Instalando dependencias de Levanter..."
yarn install --network-timeout 600000 </dev/null || die "Fallo yarn install."

if [ ! -f config.env ]; then
cat > config.env << 'EOF'
SESSION_ID = ""
SUDO = ""
FORCE_LOGOUT = "false"
VPS = "true"
DISABLE_START_MESSAGE = "false"
PREFIX = "."
STICKER_PACKNAME = "by LyFE"
ALWAYS_ONLINE = "true"
WARN_LIMIT = "3"
MAX_UPLOAD = "1900"
REJECT_CALL = "false"
TZ = "America/Asuncion"
AUTO_STATUS_VIEW = "false"
SEND_READ = "false"
AJOIN = "false"
LIST_TYPE = "list"
CMD_REACTION = "true"
ANTIWORDS = "kill,pilin"
WARN_MESSAGE = "> i _&mention Warn_"
WARN_RESET_MESSAGE = "> i _&mention warn reset_"
WARN_KICK_MESSAGE = "> i _&mention Fuiste Temporalmente Suspendido por incumplir las Normas._"
ANTILINK_MSG = "> i _&mention El Spam no se Tolera Aqui. Respeta las Reglas._"
ANTISPAM_MSG = "> i _&mention Fuiste Temporalmente Suspendido por Flood._"
ANTIWORDS_MSG = "> i _&mention no word"
PERSONAL_MESSAGE = "null"
EOF
fi

if grep -q '^SESSION_ID = ""' config.env; then
  echo -e "${M}Tienes tu SESSION_ID? (y/n):${N}"
  ask HAS_SID
  if [[ "$HAS_SID" == [yYsS]* ]]; then
    echo -e "${M}Pega tu SESSION_ID y presiona Enter:${N}"
    ask SID
    SID=$(printf '%s' "$SID" | tr -d '\r' | sed 's/^[[:space:]]*//; s/[[:space:]]*$//')
    if [ -n "$SID" ]; then
      SID_ESC=$(printf '%s' "$SID" | sed 's/[\\|&]/\\&/g')
      sed -i "s|^SESSION_ID = \"\"|SESSION_ID = \"$SID_ESC\"|" config.env
    fi
  fi
fi

if [ $S = termux ] && ! grep -qs 'cd ~/levanter && yarn start' ~/.bashrc; then
say "Configurando autoinicio..."
cat >> ~/.bashrc << 'EOF'

if [[ $- == *i* ]] && [ -z "$SSH_CONNECTION" ] && [ -d ~/levanter ]; then
  termux-wake-lock 2>/dev/null
  export GYP_DEFINES="android_ndk_path=''"
  echo -e "\033[1;33mLevanter inicia en 5 segundos. Presiona una tecla para evitarlo...\033[0m"
  if read -t 5 -n 1 -s; then
    echo -e "\033[0;31mInicio automatico cancelado.\033[0m Carpeta del bot: cd levanter"
  else
    cd ~/levanter && yarn start
  fi
fi
EOF
fi

say "Listo. Iniciando bot ahora..."
if [ -t 0 ] || ! { true </dev/tty; } 2>/dev/null; then
  yarn start
else
  yarn start </dev/tty
fi
}

main "$@"
