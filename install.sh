#!/usr/bin/env bash
# AgentZ one-command server installer.
#
#   curl -fsSL https://raw.githubusercontent.com/AgentzNetwork/agentz-releases/main/install.sh | sudo bash
#
# Installs everything a clean Ubuntu server needs (Docker, Compose, swap, security updates), asks a
# few questions (web address, admin email, install key), then pulls the private AgentZ server images
# and starts them with HTTPS. Safe to run again: existing secrets and data are always kept.
#
# Update an installed server:  sudo bash /srv/agentz/install.sh --update
# Unattended install: set the answers as environment variables and pass --yes, for example
#   AGENTZ_URL=https://ai.example.com AGENTZ_ADMIN_EMAIL=admin@example.com \
#   AGENTZ_INSTALL_KEY=ghp_... bash install.sh --yes
#
# Variables: AGENTZ_URL, AGENTZ_EXTRA_URLS (comma-separated), AGENTZ_ADMIN_EMAIL,
# AGENTZ_INSTALL_KEY, AGENTZ_INSTALL_USER (default agentz-installer),
# AGENTZ_TIMEZONE, AGENTZ_AUTO_UPDATE (yes/no), AGENTZ_VERSION (pin a release, e.g. v26.1210.1, or
# a release candidate, e.g. v26.1218.2-rc1; updates without it only follow Latest releases),
# AGENTZ_DIR (default /srv/agentz), AGENTZ_SKIP_DNS_CHECK=1.

set -Eeuo pipefail

readonly RELEASES_REPO="${AGENTZ_RELEASES_REPO:-AgentzNetwork/agentz-releases}"
readonly IMAGE_REPO="${AGENTZ_IMAGE_REPO:-ghcr.io/agentznetwork/agentz}"
readonly INSTALL_DIR="${AGENTZ_DIR:-/srv/agentz}"
readonly COMPOSE_DIR="${INSTALL_DIR}/infra/compose"
readonly ENV_FILE="${INSTALL_DIR}/.env"
readonly SUMMARY_FILE="/root/agentz-install-summary.txt"
readonly PROJECT="agentz-prod"
readonly MIN_CPUS=2
readonly MIN_RAM_MB=3800
readonly MIN_DISK_GB="${AGENTZ_MIN_DISK_GB:-20}"

MODE=install
ASSUME_YES=false
DRY_RUN=false
STAY_ON_CURRENT=false
for arg in "$@"; do
  case "$arg" in
    --update) MODE=update ;;
    --yes | -y) ASSUME_YES=true ;;
    --dry-run) DRY_RUN=true ;;
    --help | -h)
      sed -n '2,20p' "$0" 2>/dev/null | sed 's/^# \{0,1\}//'
      exit 0
      ;;
    *)
      echo "Unknown option: $arg (use --update, --yes, --dry-run or --help)" >&2
      exit 2
      ;;
  esac
done

if [[ -t 1 ]]; then
  BOLD=$'\e[1m' DIM=$'\e[2m' GREEN=$'\e[32m' YELLOW=$'\e[33m' RED=$'\e[31m' RESET=$'\e[0m'
else
  BOLD="" DIM="" GREEN="" YELLOW="" RED="" RESET=""
fi
step() { printf '\n%s==> %s%s\n' "$BOLD" "$*" "$RESET"; }
info() { printf '    %s\n' "$*"; }
ok() { printf '    %s✓%s %s\n' "$GREEN" "$RESET" "$*"; }
warn() { printf '    %s!%s %s\n' "$YELLOW" "$RESET" "$*" >&2; }
fail() {
  printf '\n%sAgentZ install stopped:%s %s\n' "$RED" "$RESET" "$*" >&2
  exit 1
}
trap 'fail "a command failed on line ${LINENO}. Fix the problem above and run the installer again; it keeps what is already done."' ERR

# Answers come from the terminal even when this script arrives on stdin through curl | bash.
TTY=""
if [[ "$ASSUME_YES" != true ]] && { : </dev/tty; } 2>/dev/null; then TTY=/dev/tty; fi

ask() { # ask VAR "Question" [default]
  local var="$1" question="$2" default="${3:-}" answer=""
  if [[ -n "${!var:-}" ]]; then return 0; fi
  if [[ -z "$TTY" ]]; then
    printf -v "$var" '%s' "$default"
    return 0
  fi
  if [[ -n "$default" ]]; then
    read -r -p "    ${question} [${default}]: " answer <"$TTY" || true
  else
    read -r -p "    ${question}: " answer <"$TTY" || true
  fi
  printf -v "$var" '%s' "${answer:-$default}"
}

ask_secret() { # ask_secret VAR "Question"
  local var="$1" question="$2" answer=""
  if [[ -n "${!var:-}" || -z "$TTY" ]]; then return 0; fi
  read -r -s -p "    ${question}: " answer <"$TTY" || true
  echo >"$TTY"
  printf -v "$var" '%s' "$answer"
}

confirm() { # confirm "Question" default(y/n)
  local answer="" default="${2:-y}"
  if [[ "$ASSUME_YES" == true || -z "$TTY" ]]; then [[ "$default" == y ]]; return; fi
  read -r -p "    $1 [$([[ "$default" == y ]] && echo Y/n || echo y/N)]: " answer <"$TTY" || true
  answer="${answer:-$default}"
  [[ "$answer" =~ ^[Yy] ]]
}

env_value() { # env_value KEY -> value from the existing .env, if any
  [[ -f "$ENV_FILE" ]] || return 0
  sed -nE "s/^[[:space:]]*$1=(.*)$/\1/p" "$ENV_FILE" | tail -n 1 | sed -E "s/^[\"'](.*)[\"']$/\1/"
}

normalize_url() {
  local url="${1%/}"
  url="$(echo "$url" | xargs)"
  [[ -z "$url" ]] && return 0
  [[ "$url" =~ ^https?:// ]] || url="https://${url}"
  echo "${url%/}"
}

host_of() {
  local host="${1#*://}"
  echo "${host%%/*}"
}

# v26.1210.1 is shown as 26.1210.01, and the release candidate v26.1218.2-rc1 as 26.1218.02-rc1.
display_version() {
  local base="${1#v}" suffix=""
  if [[ "$base" == *-* ]]; then suffix="-${base#*-}" base="${base%%-*}"; fi
  printf '%s%s\n' "$(echo "$base" | awk -F. 'NF==3 && $1>=26 {printf "%s.%04d.%02d", $1, $2, $3; next} {print}')" "$suffix"
}

# newer_release A B: whether release tag A is newer than B. A release candidate comes after the
# release before it and before its own release: v26.1218.1 < v26.1218.2-rc1 < v26.1218.2-rc2 <
# v26.1218.2.
newer_release() {
  local a="${1#v}" b="${2#v}" rank_a rank_b
  if [[ "${a%%-*}" != "${b%%-*}" ]]; then
    [[ "$(printf '%s\n' "${a%%-*}" "${b%%-*}" | sort -V | tail -n1)" == "${a%%-*}" ]]
    return
  fi
  rank_a="$(release_rank "$a")" rank_b="$(release_rank "$b")"
  ((rank_a > rank_b))
}
release_rank() { # a release outranks its candidates, which rank by number
  if [[ "$1" =~ -rc([0-9]{1,3})$ ]]; then
    echo "$((10#${BASH_REMATCH[1]}))"
  elif [[ "$1" == *-* ]]; then
    echo 0
  else
    echo 1000
  fi
}

gen_hex() { openssl rand -hex "$1"; }
gen_password() { openssl rand -base64 30 | tr -dc 'A-Za-z0-9' | head -c 20; }

compose() {
  docker compose --env-file "$ENV_FILE" \
    -f "${COMPOSE_DIR}/docker-compose.prod.yml" \
    -f "${COMPOSE_DIR}/docker-compose.prod.docker.yml" \
    -f "${COMPOSE_DIR}/docker-compose.release.yml" \
    -p "$PROJECT" "$@"
}

# ---------------------------------------------------------------------------------------------
preflight() {
  step "Checking this server"
  [[ "$(id -u)" -eq 0 ]] || fail "run as root: curl -fsSL ... | sudo bash"
  [[ -r /etc/os-release ]] || fail "unknown operating system; AgentZ needs Ubuntu 22.04 or newer."
  # shellcheck disable=SC1091
  . /etc/os-release
  local major="${VERSION_ID%%.*}"
  case "${ID:-}" in
    ubuntu) [[ "${major:-0}" -ge 22 ]] || fail "Ubuntu ${VERSION_ID} is too old; use 22.04 or newer." ;;
    debian) [[ "${major:-0}" -ge 12 ]] || fail "Debian ${VERSION_ID} is too old; use 12 or newer." ;;
    *) warn "${PRETTY_NAME:-This system} is not tested; Ubuntu 22.04+ is recommended." ;;
  esac
  ok "${PRETTY_NAME:-$ID}"

  case "$(uname -m)" in
    x86_64 | amd64) ok "CPU architecture $(uname -m)" ;;
    *) fail "AgentZ needs an Intel or AMD (x86_64) server; this one is $(uname -m)." ;;
  esac

  local cpus ram_mb disk_gb
  cpus="$(nproc)"
  ram_mb="$(awk '/MemTotal/ {print int($2/1024)}' /proc/meminfo)"
  mkdir -p "$INSTALL_DIR"
  disk_gb="$(df -Pk "$INSTALL_DIR" | awk 'NR==2 {print int($4/1048576)}')"
  [[ "$cpus" -ge "$MIN_CPUS" ]] || fail "${cpus} CPU found; AgentZ needs at least ${MIN_CPUS}."
  [[ "$ram_mb" -ge "$MIN_RAM_MB" ]] || fail "$((ram_mb / 1024)) GB memory found; AgentZ needs at least 4 GB."
  [[ "$disk_gb" -ge "$MIN_DISK_GB" ]] || fail "${disk_gb} GB free disk found; AgentZ needs at least ${MIN_DISK_GB} GB."
  ok "${cpus} CPU, $((ram_mb / 1024)) GB memory, ${disk_gb} GB free disk"
  [[ "$ram_mb" -ge 7600 ]] || warn "8 GB memory or more is recommended when agents use computers."

  local port holder
  for port in 80 443; do
    holder="$(ss -Hltnp "sport = :${port}" 2>/dev/null | sed -nE 's/.*users:\(\("([^"]+)".*/\1/p' | head -n1)"
    if [[ -n "$holder" && "$holder" != docker-proxy ]]; then
      fail "port ${port} is already used by '${holder}'. Stop it (for example: systemctl disable --now ${holder}) and run the installer again."
    fi
  done
  ok "ports 80 and 443 are free"
}

install_dependencies() {
  step "Installing system packages"
  export DEBIAN_FRONTEND=noninteractive
  apt-get update -qq
  apt-get install -y -qq ca-certificates curl git jq openssl gnupg dnsutils unattended-upgrades cron >/dev/null
  ok "curl, git, jq, openssl, dnsutils, cron"

  # Security updates install themselves; the server never reboots on its own.
  cat >/etc/apt/apt.conf.d/20auto-upgrades <<'EOF'
APT::Periodic::Update-Package-Lists "1";
APT::Periodic::Unattended-Upgrade "1";
EOF
  ok "automatic security updates on"

  if ! command -v docker >/dev/null 2>&1 || ! docker compose version >/dev/null 2>&1; then
    info "Installing Docker Engine and Compose from Docker's official repository..."
    curl -fsSL https://get.docker.com | sh >/dev/null
  fi
  systemctl enable --now docker >/dev/null 2>&1 || true
  docker compose version >/dev/null 2>&1 || fail "Docker Compose did not install."
  ok "$(docker --version | cut -d, -f1), Compose $(docker compose version --short)"

  if [[ "$(swapon --show --noheadings | wc -l)" -eq 0 ]]; then
    if [[ ! -f /swapfile ]]; then
      fallocate -l 4G /swapfile 2>/dev/null || dd if=/dev/zero of=/swapfile bs=1M count=4096 status=none
      chmod 600 /swapfile
      mkswap /swapfile >/dev/null
    fi
    swapon /swapfile 2>/dev/null || true
    grep -q '^/swapfile ' /etc/fstab || echo '/swapfile none swap sw 0 0' >>/etc/fstab
    ok "4 GB swap added"
  else
    ok "swap already set up"
  fi
}

public_ip() {
  curl -4 -fsS --max-time 8 https://api.ipify.org 2>/dev/null ||
    curl -4 -fsS --max-time 8 https://ifconfig.me 2>/dev/null || true
}

check_dns() { # check_dns host
  local host="$1" server_ip resolved
  [[ "${AGENTZ_SKIP_DNS_CHECK:-}" == 1 ]] && return 0
  server_ip="$(public_ip)"
  while true; do
    resolved="$(dig +short A "$host" @1.1.1.1 2>/dev/null | grep -E '^[0-9.]+$' | tr '\n' ' ' | xargs || true)"
    if [[ -n "$server_ip" && " $resolved " == *" $server_ip "* ]]; then
      ok "${host} points to this server (${server_ip})"
      return 0
    fi
    warn "${host} resolves to '${resolved:-nothing}', but this server is ${server_ip:-unknown}."
    info "Add a DNS A record: ${host} -> ${server_ip:-this server IP}. HTTPS certificates need it."
    if [[ -z "$TTY" ]]; then
      warn "Continuing without a matching DNS record; HTTPS starts working once DNS is right."
      return 0
    fi
    if confirm "Check again now? (No continues anyway)" y; then
      info "Waiting 20 seconds for DNS..."
      sleep 20
    else
      return 0
    fi
  done
}

# ---------------------------------------------------------------------------------------------
gather_answers() {
  step "A few questions"
  local existing_url existing_admin
  existing_url="$(env_value WEB_ORIGIN)"
  existing_admin="$(env_value AGENTZ_ADMIN_EMAILS)"

  while true; do
    ask AGENTZ_URL "Web address for AgentZ (e.g. https://ai.yourcompany.com)" "$existing_url"
    AGENTZ_URL="$(normalize_url "${AGENTZ_URL:-}")"
    PRIMARY_HOST="$(host_of "$AGENTZ_URL")"
    if [[ "$PRIMARY_HOST" =~ ^[A-Za-z0-9.-]+\.[A-Za-z]{2,}$ ]]; then break; fi
    [[ -z "$TTY" ]] && fail "set AGENTZ_URL to the server's web address, e.g. https://ai.example.com."
    warn "That does not look like a web address. Try again."
    AGENTZ_URL=""
  done
  check_dns "$PRIMARY_HOST"

  ask AGENTZ_EXTRA_URLS "Other organization web addresses (optional, comma-separated)" "$(env_value EXTRA_AUTH_ORIGINS)"
  EXTRA_ORIGINS=""
  if [[ -n "${AGENTZ_EXTRA_URLS// /}" ]]; then
    local item list=()
    IFS=',' read -ra items <<<"$AGENTZ_EXTRA_URLS"
    for item in "${items[@]}"; do
      item="$(normalize_url "$item")"
      [[ -n "$item" ]] && list+=("$item")
    done
    EXTRA_ORIGINS="$(IFS=','; echo "${list[*]}")"
  fi

  while true; do
    ask AGENTZ_ADMIN_EMAIL "Super Admin email" "$existing_admin"
    AGENTZ_ADMIN_EMAIL="$(echo "${AGENTZ_ADMIN_EMAIL:-}" | tr '[:upper:]' '[:lower:]' | xargs)"
    [[ "$AGENTZ_ADMIN_EMAIL" =~ ^[^@[:space:]]+@[^@[:space:]]+\.[^@[:space:]]+$ ]] && break
    [[ -z "$TTY" ]] && fail "set AGENTZ_ADMIN_EMAIL to the Super Admin's email address."
    warn "That is not an email address. Try again."
    AGENTZ_ADMIN_EMAIL=""
  done

  AGENTZ_INSTALL_USER="${AGENTZ_INSTALL_USER:-$(cat /root/.agentz-install-user 2>/dev/null || echo agentz-installer)}"
  if [[ -z "${AGENTZ_INSTALL_KEY:-}" && -f /root/.agentz-install-key ]]; then
    AGENTZ_INSTALL_KEY="$(cat /root/.agentz-install-key)"
    ok "using the saved install key"
  fi
  while [[ -z "${AGENTZ_INSTALL_KEY:-}" ]]; do
    [[ -z "$TTY" ]] && fail "set AGENTZ_INSTALL_KEY to the install key AgentZ gave you."
    info "The install key lets this server download the private AgentZ images (it starts with ghp_)."
    ask_secret AGENTZ_INSTALL_KEY "Install key (hidden)"
  done

  # Model keys are added per organization in Settings, not for the whole server. A key an older
  # install already wrote to .env is kept, so rerunning the installer does not take models away.
  OPENROUTER_API_KEY="$(env_value OPENROUTER_API_KEY)"

  local current_tz
  current_tz="$(timedatectl show -p Timezone --value 2>/dev/null || echo UTC)"
  ask AGENTZ_TIMEZONE "Server timezone" "${current_tz:-UTC}"

  if [[ -z "${AGENTZ_AUTO_UPDATE:-}" ]]; then
    if [[ -f /etc/cron.d/agentz-update ]]; then AGENTZ_AUTO_UPDATE=yes; else AGENTZ_AUTO_UPDATE=no; fi
    if [[ -n "$TTY" ]] && confirm "Install new AgentZ releases automatically every night at 03:30?" "$([[ $AGENTZ_AUTO_UPDATE == yes ]] && echo y || echo n)"; then
      AGENTZ_AUTO_UPDATE=yes
    elif [[ -n "$TTY" ]]; then
      AGENTZ_AUTO_UPDATE=no
    fi
  fi
}

registry_login() {
  step "Signing in to the AgentZ image registry"
  if [[ "$DRY_RUN" == true ]]; then
    ok "skipped (dry run)"
    return 0
  fi
  while ! printf '%s' "$AGENTZ_INSTALL_KEY" | docker login ghcr.io -u "$AGENTZ_INSTALL_USER" --password-stdin >/dev/null 2>&1; do
    [[ -z "$TTY" ]] && fail "the install key was refused. Check it was copied in full and has not expired or been revoked."
    warn "The install key was refused (copied in part, expired or revoked). Enter a new one."
    AGENTZ_INSTALL_KEY=""
    while [[ -z "$AGENTZ_INSTALL_KEY" ]]; do ask_secret AGENTZ_INSTALL_KEY "Install key (hidden)"; done
  done
  umask 077
  printf '%s' "$AGENTZ_INSTALL_KEY" >/root/.agentz-install-key
  printf '%s' "$AGENTZ_INSTALL_USER" >/root/.agentz-install-user
  umask 022
  ok "signed in as ${AGENTZ_INSTALL_USER}; key saved for updates (root only)"
}

# A release is installable only once both of its images are published; until then nothing changes.
check_images() { # check_images TAG
  local image
  [[ "$DRY_RUN" == true ]] && return 0
  for image in app computer; do
    docker manifest inspect "${IMAGE_REPO}/${image}:${1}" >/dev/null 2>&1 ||
      fail "the ${image} image for AgentZ $(display_version "$1") is not published yet. Nothing was changed; try again later."
  done
  ok "images for $(display_version "$1") are published"
}

fetch_bundle() {
  step "Downloading the AgentZ server files"
  local url tmp
  if [[ -n "${AGENTZ_VERSION:-}" ]]; then
    [[ "$AGENTZ_VERSION" =~ ^v[0-9]{1,4}\.[0-9]{1,4}\.[0-9]{1,4}(-rc[1-9][0-9]{0,2})?$ ]] ||
      fail "AGENTZ_VERSION must name a release such as v26.1210.1 or v26.1218.2-rc1, not '${AGENTZ_VERSION}'."
    url="https://github.com/${RELEASES_REPO}/releases/download/${AGENTZ_VERSION}/agentz-server.tar.gz"
  else
    url="https://github.com/${RELEASES_REPO}/releases/latest/download/agentz-server.tar.gz"
  fi
  tmp="$(mktemp -d)"
  if [[ -n "${AGENTZ_BUNDLE_FILE:-}" ]]; then
    cp "$AGENTZ_BUNDLE_FILE" "${tmp}/agentz-server.tar.gz"
  else
    download_bundle "$url" "${tmp}/agentz-server.tar.gz" || fail "could not download ${url}."
  fi
  tar -xzf "${tmp}/agentz-server.tar.gz" -C "$tmp"
  [[ -f "${tmp}/agentz-server/VERSION" ]] || fail "the server bundle is incomplete."
  RELEASE_TAG="$(sed -nE 's/^tag=(.*)$/\1/p' "${tmp}/agentz-server/VERSION")"
  RELEASE_COMMIT="$(sed -nE 's/^commit=(.*)$/\1/p' "${tmp}/agentz-server/VERSION")"
  [[ -n "$RELEASE_TAG" ]] || fail "the server bundle has no version."
  # An update that names no release follows Latest, which is never a release candidate. A server
  # already on something newer, such as a candidate, keeps it and its files until Latest passes it.
  local current
  current="$(env_value AGENTZ_IMAGE_TAG)"
  if [[ "$MODE" == update && -z "${AGENTZ_VERSION:-}" && -n "$current" ]] && newer_release "$current" "$RELEASE_TAG"; then
    rm -rf "$tmp"
    STAY_ON_CURRENT=true
    ok "AgentZ $(display_version "$current") is newer than the latest release ($(display_version "$RELEASE_TAG")); nothing to update"
    return 0
  fi
  check_images "$RELEASE_TAG"
  mkdir -p "$COMPOSE_DIR/downloads"
  cp -f "${tmp}"/agentz-server/infra/compose/* "$COMPOSE_DIR/" 2>/dev/null || true
  cp -f "${tmp}/agentz-server/VERSION" "${INSTALL_DIR}/VERSION"
  cp -f "${tmp}/agentz-server/install.sh" "${INSTALL_DIR}/install.sh" 2>/dev/null || true
  chmod +x "$COMPOSE_DIR"/*.sh "${INSTALL_DIR}/install.sh" 2>/dev/null || true
  rm -rf "$tmp"
  ok "AgentZ $(display_version "$RELEASE_TAG") (${RELEASE_COMMIT:0:12})"
}

write_env() {
  step "Writing settings"
  local key
  # Secrets are made once. Changing ENCRYPTION_KEY or a database password would lock out the data.
  for key in POSTGRES_PASSWORD POSTGRES_APP_PASSWORD; do
    printf -v "$key" '%s' "$(env_value "$key")"
    [[ -n "${!key}" ]] || printf -v "$key" '%s' "$(gen_hex 16)"
  done
  for key in BETTER_AUTH_SECRET ENCRYPTION_KEY SANDBOX_SUPERVISOR_TOKEN SCREEN_PROXY_SECRET; do
    printf -v "$key" '%s' "$(env_value "$key")"
    [[ -n "${!key}" ]] || printf -v "$key" '%s' "$(gen_hex 32)"
  done
  if [[ -f "$ENV_FILE" ]]; then
    cp -p "$ENV_FILE" "${ENV_FILE}.bak.$(date +%Y%m%d%H%M%S)"
    ok "kept the existing secrets (backup of the old settings saved next to .env)"
  fi
  local signups
  signups="$(env_value SIGNUPS_ENABLED)"
  umask 077
  cat >"$ENV_FILE" <<EOF
# Written by the AgentZ installer on $(date -u +%Y-%m-%dT%H:%M:%SZ). Rerun it to change answers.
# Keep a copy of ENCRYPTION_KEY somewhere safe: stored credentials cannot be read without it.
AGENTZ_INSTALL_MODE=images
NODE_ENV=production
AGENTZ_HOST=${PRIMARY_HOST}
AGENTZ_PUBLIC_URL=${AGENTZ_URL}
AGENTZ_PUBLIC_ORIGIN=${AGENTZ_URL}
WEB_ORIGIN=${AGENTZ_URL}
API_URL=${AGENTZ_URL}
BETTER_AUTH_URL=${AGENTZ_URL}
INGRESS_PUBLIC_URL=${AGENTZ_URL}
EXTRA_AUTH_ORIGINS=${EXTRA_ORIGINS}
AGENTZ_ADMIN_EMAILS=${AGENTZ_ADMIN_EMAIL}
SIGNUPS_ENABLED=${signups:-false}
PHONE_CALLS_ENABLED=true

SANDBOX_PROVIDER=docker
AGENT_RUNTIME=pi
WAKEUP_DRIVER=graphile
DATA_DIR=/data
AGENTZ_DEPLOY_DIR=${INSTALL_DIR}
AGENTZ_IMAGE=${IMAGE_REPO}/app
AGENTZ_IMAGE_TAG=${RELEASE_TAG}
AGENTZ_COMPUTER_IMAGE=${IMAGE_REPO}/computer
AGENTZ_COMPUTER_IMAGE_TAG=${RELEASE_TAG}
GIT_SHA=${RELEASE_COMMIT}

POSTGRES_USER=agentz
POSTGRES_DB=agentz
POSTGRES_PASSWORD=${POSTGRES_PASSWORD}
POSTGRES_APP_PASSWORD=${POSTGRES_APP_PASSWORD}

BETTER_AUTH_SECRET=${BETTER_AUTH_SECRET}
ENCRYPTION_KEY=${ENCRYPTION_KEY}
SANDBOX_SUPERVISOR_TOKEN=${SANDBOX_SUPERVISOR_TOKEN}
SCREEN_PROXY_SECRET=${SCREEN_PROXY_SECRET}
EOF
  # Only a key kept from an older install; new installs never write one.
  [[ -n "${OPENROUTER_API_KEY:-}" ]] && printf '\nOPENROUTER_API_KEY=%s\n' "$OPENROUTER_API_KEY" >>"$ENV_FILE"
  umask 022
  chmod 600 "$ENV_FILE"
  ok "${ENV_FILE} (root only)"

  if [[ "$DRY_RUN" != true && -n "${AGENTZ_TIMEZONE:-}" ]] && command -v timedatectl >/dev/null 2>&1; then
    timedatectl set-timezone "$AGENTZ_TIMEZONE" 2>/dev/null && ok "timezone ${AGENTZ_TIMEZONE}" ||
      warn "unknown timezone '${AGENTZ_TIMEZONE}'; kept $(timedatectl show -p Timezone --value)"
  fi
}

download_apps() {
  step "Downloading the Android and Windows apps for ${AGENTZ_URL:-this server}/downloads"
  local name tmp
  if [[ "$DRY_RUN" == true ]]; then
    ok "skipped (dry run)"
    return 0
  fi
  if [[ "$RELEASE_TAG" == *-rc* ]]; then
    ok "skipped: release candidates ship no apps, so the ones already here stay"
    return 0
  fi
  for name in agentz.apk AgentZ-Setup.exe latest.yml; do
    tmp="${COMPOSE_DIR}/downloads/${name}.tmp"
    if curl -fsSL "https://github.com/${RELEASES_REPO}/releases/download/${RELEASE_TAG}/${name}" -o "$tmp" && [[ -s "$tmp" ]]; then
      if [[ "$name" == *.apk && "$(head -c 2 "$tmp")" != PK ]]; then
        rm -f "$tmp"
        warn "${name} from the release is not an APK; skipped"
        continue
      fi
      mv -f "$tmp" "${COMPOSE_DIR}/downloads/${name}"
      ok "${name} ($(du -h "${COMPOSE_DIR}/downloads/${name}" | cut -f1))"
    else
      rm -f "$tmp"
      warn "could not download ${name}; installed apps still update from GitHub"
    fi
  done
}

start_stack() {
  step "Downloading AgentZ $(display_version "$RELEASE_TAG") (the first download is several GB and takes a few minutes)"
  if [[ "$DRY_RUN" == true ]]; then
    compose config --quiet && ok "compose configuration is valid (dry run, nothing started)"
    return 0
  fi
  compose pull --quiet
  step "Starting AgentZ $(display_version "$RELEASE_TAG")"
  compose up -d --no-build --remove-orphans
  info "Waiting for AgentZ to report healthy..."

  for _ in $(seq 1 90); do
    if compose exec -T api node -e "fetch('http://127.0.0.1:3100/health').then(r=>process.exit(r.ok?0:1)).catch(()=>process.exit(1))" >/dev/null 2>&1; then
      ok "AgentZ is running"
      return 0
    fi
    sleep 5
  done
  fail "AgentZ did not become healthy within 7 minutes. See: docker compose -p ${PROJECT} logs --tail=80 api migrate"
}

bootstrap_admin() {
  step "Creating the Super Admin account"
  TEMP_PASSWORD=""
  if [[ "$DRY_RUN" == true ]]; then
    ok "skipped (dry run)"
    return 0
  fi
  local exists safe_email
  safe_email="${AGENTZ_ADMIN_EMAIL//[^a-z0-9@._+-]/}"
  exists="$(compose exec -T postgres psql -U agentz -d agentz -tAc \
    "SELECT count(*) FROM \"user\" WHERE lower(email) = '${safe_email}'" 2>/dev/null | tr -d '[:space:]' || echo 0)"
  if [[ "${exists:-0}" != 0 ]]; then
    ok "${AGENTZ_ADMIN_EMAIL} already has an account; its password is unchanged"
    return 0
  fi
  TEMP_PASSWORD="$(gen_password)"
  if compose exec -T -e OWNER_EMAIL="$AGENTZ_ADMIN_EMAIL" -e OWNER_PASSWORD="$TEMP_PASSWORD" \
    api node dist/cli/bootstrap-owner.js >/dev/null; then
    ok "${AGENTZ_ADMIN_EMAIL} created with a temporary password"
  else
    TEMP_PASSWORD=""
    warn "could not create the account automatically. Sign up at ${AGENTZ_URL} with ${AGENTZ_ADMIN_EMAIL} instead."
  fi
}

schedule_jobs() {
  step "Scheduling backups${AGENTZ_AUTO_UPDATE:+ and updates}"
  mkdir -p /srv/backups
  cat >/etc/cron.d/agentz-backup <<EOF
# Daily AgentZ database backup at 02:30, keeping 14 days.
30 2 * * * root cd ${INSTALL_DIR} && docker compose -p ${PROJECT} --env-file .env -f infra/compose/docker-compose.prod.yml -f infra/compose/docker-compose.prod.docker.yml -f infra/compose/docker-compose.release.yml exec -T postgres pg_dump -U agentz -Fc agentz > /srv/backups/agentz-\$(date +\\%Y\\%m\\%d).dump 2>>/var/log/agentz-backup.log && find /srv/backups -name 'agentz-*.dump' -mtime +14 -delete
EOF
  ok "daily database backup to /srv/backups at 02:30 (14 days kept)"
  if [[ "${AGENTZ_AUTO_UPDATE:-no}" == yes ]]; then
    cat >/etc/cron.d/agentz-update <<EOF
# Nightly AgentZ update at 03:30 (rerun the installer to turn it off).
30 3 * * * root bash ${INSTALL_DIR}/install.sh --update >>/var/log/agentz-update.log 2>&1
EOF
    ok "nightly updates at 03:30"
  else
    rm -f /etc/cron.d/agentz-update
    ok "updates are manual: sudo bash ${INSTALL_DIR}/install.sh --update"
  fi
}

# download_bundle URL FILE: fetches the server bundle, trying again every 3 s for up to 75 s
# (AGENTZ_NETWORK_RETRY_SECONDS, which tests shorten) when the network blips: could not resolve the
# proxy or host, connect, finish HTTP/2 or the transfer, timed out, failed the TLS handshake, or got
# an empty, unsent or cut-off reply (curl exit 5 6 7 16 18 28 35 52 55 56 92). Any HTTP error, such
# as 404 for a release that is not published, fails at once. A loop rather than --retry-all-errors,
# which needs curl 7.71 or newer.
download_bundle() {
  local limit=75 deadline status
  [[ "${AGENTZ_NETWORK_RETRY_SECONDS:-}" =~ ^[0-9]{1,4}$ ]] && limit="$AGENTZ_NETWORK_RETRY_SECONDS"
  deadline=$((SECONDS + limit))
  while :; do
    status=0
    curl -fsSL --max-time 60 "$1" -o "$2" || status=$?
    case "$status" in
      5 | 6 | 7 | 16 | 18 | 28 | 35 | 52 | 55 | 56 | 92) ;;
      *) return "$status" ;;
    esac
    ((SECONDS + 4 <= deadline)) || return "$status"
    warn "could not reach GitHub (curl exit ${status}); trying again"
    sleep 3
  done
}

# Lets a Super Admin start updates from Settings; see infra/compose/host-updater.sh.
install_host_updater() {
  [[ "$DRY_RUN" == true ]] && return 0
  if ! command -v systemctl >/dev/null 2>&1 || [[ ! -d /run/systemd/system ]]; then
    warn "systemd is not running, so updates cannot start from Settings; use install.sh --update"
    return 0
  fi
  bash "${COMPOSE_DIR}/host-updater.sh" install installer >/dev/null
  ok "updates can start from Settings > Platform Updates"
}

write_summary() {
  local lines
  lines="AgentZ $(display_version "$RELEASE_TAG") installed $(date -u +%Y-%m-%dT%H:%M:%SZ)
  Web address:      ${AGENTZ_URL}
  Other addresses:  ${EXTRA_ORIGINS:-none}
  Super Admin:      ${AGENTZ_ADMIN_EMAIL}
  Temp password:    ${TEMP_PASSWORD:-unchanged (account already existed)}
  Android app:      ${AGENTZ_URL}/downloads/agentz.apk
  Windows app:      ${AGENTZ_URL}/downloads/AgentZ-Setup.exe
  Settings file:    ${ENV_FILE} (back up ENCRYPTION_KEY)
  Backups:          /srv/backups (daily)
  Update:           sudo bash ${INSTALL_DIR}/install.sh --update"
  umask 077
  printf '%s\n' "$lines" >"$SUMMARY_FILE"
  umask 022
  printf '\n%s==========================================%s\n' "$GREEN" "$RESET"
  printf '%s  AgentZ is ready%s\n' "$BOLD" "$RESET"
  printf '%s==========================================%s\n' "$GREEN" "$RESET"
  printf '%s\n' "$lines" | sed 1d
  printf '\n  Sign in at %s, then change the temporary password in Settings.\n' "$AGENTZ_URL"
  printf '  %sThis summary is saved in %s (root only).%s\n\n' "$DIM" "$SUMMARY_FILE" "$RESET"
}

# ---------------------------------------------------------------------------------------------
update_server() {
  [[ "$(id -u)" -eq 0 ]] || fail "run as root: sudo bash ${INSTALL_DIR}/install.sh --update"
  [[ -f "$ENV_FILE" ]] || fail "no AgentZ install found in ${INSTALL_DIR}; run the installer without --update."
  step "Updating AgentZ"
  local previous
  previous="$(env_value AGENTZ_IMAGE_TAG)"
  AGENTZ_URL="$(env_value WEB_ORIGIN)"
  AGENTZ_INSTALL_KEY="$(cat /root/.agentz-install-key 2>/dev/null || true)"
  AGENTZ_INSTALL_USER="$(cat /root/.agentz-install-user 2>/dev/null || echo agentz-installer)"
  [[ -n "$AGENTZ_INSTALL_KEY" ]] || fail "no saved install key; run the installer again to enter one."
  registry_login
  fetch_bundle
  # Before the early exit, so a server picks the host updater up on its next update run.
  install_host_updater
  [[ "$STAY_ON_CURRENT" == true ]] && exit 0
  if [[ "$RELEASE_TAG" == "$previous" && "${AGENTZ_FORCE:-}" != 1 ]]; then
    ok "already on the latest release ($(display_version "$RELEASE_TAG"))"
    exit 0
  fi
  step "Backing up the database"
  mkdir -p /srv/backups
  compose exec -T postgres pg_dump -U agentz -Fc agentz >"/srv/backups/agentz-pre-${RELEASE_TAG}.dump"
  ok "database backed up to /srv/backups/agentz-pre-${RELEASE_TAG}.dump"
  sed -i -E "s/^AGENTZ_IMAGE_TAG=.*/AGENTZ_IMAGE_TAG=${RELEASE_TAG}/; s/^AGENTZ_COMPUTER_IMAGE_TAG=.*/AGENTZ_COMPUTER_IMAGE_TAG=${RELEASE_TAG}/; s/^GIT_SHA=.*/GIT_SHA=${RELEASE_COMMIT}/" "$ENV_FILE"
  download_apps
  start_stack
  docker image prune -f >/dev/null 2>&1 || true
  ok "updated from $(display_version "${previous:-unknown}") to $(display_version "$RELEASE_TAG")"
}

main() {
  printf '\n%sAgentZ server installer%s\n' "$BOLD" "$RESET"
  if [[ "$MODE" == update ]]; then
    update_server
    return
  fi
  preflight
  if [[ "$DRY_RUN" != true ]]; then install_dependencies; fi
  gather_answers
  registry_login
  fetch_bundle
  write_env
  install_host_updater
  download_apps
  start_stack
  bootstrap_admin
  if [[ "$DRY_RUN" != true ]]; then schedule_jobs; fi
  write_summary
}

main
