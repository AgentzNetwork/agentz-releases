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
# Agents answer Microsoft Teams calls by agent name (on or off, on the version already installed):
#   sudo bash /srv/agentz/install.sh --teams-calling on
# Restore a backup onto a new server (it installs AgentZ first when needed):
#   curl -fsSL https://raw.githubusercontent.com/AgentzNetwork/agentz-releases/main/install.sh |
#     sudo bash -s -- --restore /root/agentz-backup-....agentzbackup
# Unattended install: set the answers as environment variables and pass --yes, for example
#   AGENTZ_URL=https://ai.example.com AGENTZ_ADMIN_EMAIL=admin@example.com \
#   AGENTZ_INSTALL_KEY=ghp_... bash install.sh --yes
#
# Variables: AGENTZ_URL, AGENTZ_EXTRA_URLS (comma-separated), AGENTZ_ADMIN_EMAIL,
# AGENTZ_INSTALL_KEY, AGENTZ_INSTALL_USER (default agentz-installer),
# AGENTZ_TIMEZONE, AGENTZ_AUTO_UPDATE (yes/no), AGENTZ_VERSION (pin a release, e.g. v26.1210.1, or
# a release candidate, e.g. v26.1218.2-rc1; updates without it only follow Latest releases),
# AGENTZ_TEAMS_CALLING (yes/no: answer Microsoft Teams calls by agent name; kept until changed),
# AGENTZ_DIR (default /srv/agentz), AGENTZ_SKIP_DNS_CHECK=1, AGENTZ_RESTORE_SOURCE (the old server's
# ID, checked by --restore; with --yes the backup password is the first line of standard input).

set -Eeuo pipefail

readonly RELEASES_REPO="${AGENTZ_RELEASES_REPO:-AgentzNetwork/agentz-releases}"
readonly IMAGE_REPO="${AGENTZ_IMAGE_REPO:-ghcr.io/agentznetwork/agentz}"
readonly INSTALL_DIR="${AGENTZ_DIR:-/srv/agentz}"
readonly COMPOSE_DIR="${INSTALL_DIR}/infra/compose"
ENV_FILE="${INSTALL_DIR}/.env" DRY_ENV_FILE=""
readonly SUMMARY_FILE="/root/agentz-install-summary.txt"
readonly PROJECT="agentz-prod"
readonly MIN_CPUS=2
readonly MIN_RAM_MB=3800
readonly MIN_DISK_GB="${AGENTZ_MIN_DISK_GB:-20}"
readonly TEAMS_PROFILE="teams-calling"
# What the installer writes in .env itself. Every other line there, whoever added it, is kept.
readonly OWN_KEYS="AGENTZ_INSTALL_MODE NODE_ENV AGENTZ_HOST AGENTZ_PUBLIC_URL AGENTZ_PUBLIC_ORIGIN WEB_ORIGIN API_URL BETTER_AUTH_URL INGRESS_PUBLIC_URL AGENTZ_EXTRA_AUTH_ORIGINS EXTRA_AUTH_ORIGINS AGENTZ_ADMIN_EMAILS SIGNUPS_ENABLED PHONE_CALLS_ENABLED SANDBOX_PROVIDER AGENT_RUNTIME WAKEUP_DRIVER DATA_DIR AGENTZ_DEPLOY_DIR AGENTZ_IMAGE AGENTZ_IMAGE_TAG AGENTZ_COMPUTER_IMAGE AGENTZ_COMPUTER_IMAGE_TAG GIT_SHA POSTGRES_USER POSTGRES_DB POSTGRES_PASSWORD POSTGRES_APP_PASSWORD BETTER_AUTH_SECRET ENCRYPTION_KEY SANDBOX_SUPERVISOR_TOKEN SCREEN_PROXY_SECRET"

MODE=install
ASSUME_YES=false
DRY_RUN=false
STAY_ON_CURRENT=false
RESTORE_FILE=""
TEAMS_SWITCH=false
while (($#)); do
  case "$1" in
    --update) MODE=update ;;
    --teams-calling)
      case "${2:-}" in
        on) AGENTZ_TEAMS_CALLING=yes ;;
        off) AGENTZ_TEAMS_CALLING=no ;;
        *) echo "--teams-calling needs on or off, for example --teams-calling on" >&2; exit 2 ;;
      esac
      TEAMS_SWITCH=true
      shift
      ;;
    --restore)
      MODE=restore RESTORE_FILE="${2:-}"
      [[ -f "$RESTORE_FILE" ]] || { echo "--restore needs the backup file, for example --restore /root/agentz-backup.agentzbackup" >&2; exit 2; }
      RESTORE_FILE="$(readlink -f "$RESTORE_FILE")"
      shift
      ;;
    --yes | -y) ASSUME_YES=true ;;
    --dry-run) DRY_RUN=true ;;
    --help | -h)
      sed -n '2,27p' "$0" 2>/dev/null | sed 's/^# \{0,1\}//'
      exit 0
      ;;
    *)
      echo "Unknown option: $1 (use --update, --restore FILE, --teams-calling on|off, --yes, --dry-run or --help)" >&2
      exit 2
      ;;
  esac
  shift
done
case "${AGENTZ_TEAMS_CALLING:-}" in
  "" | yes | no) ;;
  on) AGENTZ_TEAMS_CALLING=yes ;;
  off) AGENTZ_TEAMS_CALLING=no ;;
  *) echo "AGENTZ_TEAMS_CALLING must be yes or no" >&2; exit 2 ;;
esac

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

env_raw() { # env_raw KEY -> the value as written in .env, quotes included (`export KEY=` too)
  [[ -f "$ENV_FILE" ]] || return 0
  sed -nE "s/^[[:space:]]*(export[[:space:]]+)?$1[[:space:]]*=[[:space:]]*(.*)$/\2/p" "$ENV_FILE" | tail -n 1
}

env_value() { # env_value KEY -> value from the existing .env, if any, without its quotes or # note
  env_raw "$1" | sed -E "s/^\"((\\\\.|[^\"\\\\])*)\"[[:space:]]*(#.*)?$/\1/; t; s/^'([^']*)'[[:space:]]*(#.*)?$/\1/; t; s/[[:space:]]+#.*$//; s/[[:space:]]+$//"
}

set_env_value() { # set_env_value KEY VALUE: writes it to .env once; an empty value removes it
  sed -i -E "/^[[:space:]]*(export[[:space:]]+)?$1[[:space:]]*=/d" "$ENV_FILE"
  # A hand-edited file may not end its last line.
  [[ ! -s "$ENV_FILE" || -z "$(tail -c 1 "$ENV_FILE")" ]] || echo >>"$ENV_FILE"
  [[ -z "$2" ]] || printf '%s=%s\n' "$1" "$2" >>"$ENV_FILE"
}

# The extra sign-in addresses. Before 26.1231.1 the installer wrote them as EXTRA_AUTH_ORIGINS,
# which nothing reads, so they are taken from there when the right name is not set.
extra_origins_value() {
  local value
  value="$(env_value AGENTZ_EXTRA_AUTH_ORIGINS)"
  [[ -n "$value" ]] || value="$(env_value EXTRA_AUTH_ORIGINS)"
  printf '%s' "$value"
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
  docker compose --env-file "${DRY_ENV_FILE:-$ENV_FILE}" \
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

  ask AGENTZ_EXTRA_URLS "Other organization web addresses (optional, comma-separated)" "$(extra_origins_value)"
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
  # install already wrote to .env is kept with the other settings (keep_other_settings).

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

  # Unattended installs leave it as it is (off on a new server) unless AGENTZ_TEAMS_CALLING says.
  if [[ -z "${AGENTZ_TEAMS_CALLING:-}" && -n "$TTY" ]]; then
    info "Agents can answer Microsoft Teams calls made to them by name. It runs one more service, which"
    info "uses up to 4 GB memory during calls. You can change this later with --teams-calling on|off."
    if confirm "Answer Microsoft Teams calls by agent name?" "$(teams_calling_on && echo y || { [[ -f "$ENV_FILE" ]] && echo n || echo y; })"; then
      AGENTZ_TEAMS_CALLING=yes
    else
      AGENTZ_TEAMS_CALLING=no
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

# --- Microsoft Teams calls by agent name (the teams-calling compose profile) ---------------------
# On means COMPOSE_PROFILES has teams-calling and TEAMS_CALLING_SECRET is set.
# On, or paused by an update that couldn't download its image (TEAMS_CALLING_PAUSED=yes).
teams_calling_on() {
  [[ "$(env_value TEAMS_CALLING_PAUSED)" == yes ]] ||
    grep -qE "^[[:space:]]*${TEAMS_PROFILE}[[:space:]]*$" <<<"$(env_value COMPOSE_PROFILES | tr ',' '\n')"
}

profiles_without_teams() {
  env_value COMPOSE_PROFILES | tr ',' '\n' | sed -E 's/^[[:space:]]+|[[:space:]]+$//g' |
    { grep -vx -e "$TEAMS_PROFILE" -e '' || true; } | paste -sd, -
}

# The rest is in infra/compose/teams-calling.sh, which comes with the server files. Until they are
# here (a new server, or a release from before 26.1231.1), Teams calls stay as they are.
plan_teams_calling() { :; }
configure_teams_calling() { :; }
apply_teams_hold() { :; }
record_teams_hold() { :; }
pull_teams_image() { :; }
finish_teams_calling() { :; }
teams_summary() { teams_calling_on && echo on || echo off; }
switch_teams_calling() { fail "this server's files have no Teams calling switch yet; update first: sudo bash ${INSTALL_DIR}/install.sh --update"; }
load_teams_calling() {
  # shellcheck source=../compose/teams-calling.sh
  [[ ! -f "${COMPOSE_DIR}/teams-calling.sh" ]] || . "${COMPOSE_DIR}/teams-calling.sh"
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
  if [[ "$DRY_RUN" == true && -f "$ENV_FILE" ]]; then
    rm -rf "$tmp"
    ok "AgentZ $(display_version "$RELEASE_TAG") (${RELEASE_COMMIT:0:12}); the server's files not changed (dry run)"
    return 0
  fi
  mkdir -p "$COMPOSE_DIR/downloads"
  [[ "$MODE" != update ]] || keep_host_backup "${tmp}/agentz-server/infra/compose/host-backup.sh"
  cp -f "${tmp}"/agentz-server/infra/compose/* "$COMPOSE_DIR/" 2>/dev/null || true
  cp -f "${tmp}/agentz-server/VERSION" "${INSTALL_DIR}/VERSION"
  cp -f "${tmp}/agentz-server/install.sh" "${INSTALL_DIR}/install.sh" 2>/dev/null || true
  chmod +x "$COMPOSE_DIR"/*.sh "${INSTALL_DIR}/install.sh" 2>/dev/null || true
  rm -rf "$tmp"
  ok "AgentZ $(display_version "$RELEASE_TAG") (${RELEASE_COMMIT:0:12})"
}

# The six secrets. Changing ENCRYPTION_KEY or a database password would lock out the data, so they
# are made only on a server with no settings and no data, and otherwise kept exactly as written.
readonly SECRET_KEYS="POSTGRES_PASSWORD POSTGRES_APP_PASSWORD BETTER_AUTH_SECRET ENCRYPTION_KEY SANDBOX_SUPERVISOR_TOKEN SCREEN_PROXY_SECRET"
read_secrets() {
  local key
  # Checked on a dry run too: it would write a .env with new keys for the next run to use.
  [[ -f "$ENV_FILE" ]] || ! docker volume inspect "${PROJECT}_postgres" >/dev/null 2>&1 ||
    fail "this server has AgentZ data but no ${ENV_FILE}, so its keys are missing. Nothing was changed. Put the .env back from a copy (an older one may be next to it as .env.bak.*), then run the installer again."
  for key in $SECRET_KEYS; do
    if [[ -f "$ENV_FILE" ]]; then
      [[ -n "$(env_value "$key")" ]] || fail "${ENV_FILE} has no value for ${key}, which this server's data needs. Nothing was changed. Put the old value back (a copy of .env may be next to it as .env.bak.*), then run the installer again."
      printf -v "$key" '%s' "$(env_raw "$key")"
    else
      printf -v "$key" '%s' "$(gen_hex "$([[ "$key" == POSTGRES_* ]] && echo 16 || echo 32)")"
    fi
  done
}

write_env() {
  step "Writing settings"
  local signups phone_calls previous="" target="$ENV_FILE" tmp
  if [[ -f "$ENV_FILE" ]]; then
    previous="$(mktemp)"
    cp -p "$ENV_FILE" "$previous"
  fi
  signups="$(env_value SIGNUPS_ENABLED)" phone_calls="$(env_value PHONE_CALLS_ENABLED)"
  mkdir -p "$INSTALL_DIR"
  umask 077
  # Written next to .env and moved into place, so .env is never half written. A dry run on an
  # installed server writes nothing in its folder.
  if [[ "$DRY_RUN" == true && -n "$previous" ]]; then tmp="$(mktemp)"; else tmp="$(mktemp "${ENV_FILE}.new.XXXXXX")"; fi
  ENV_FILE="$tmp"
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
AGENTZ_EXTRA_AUTH_ORIGINS=${EXTRA_ORIGINS}
AGENTZ_ADMIN_EMAILS=${AGENTZ_ADMIN_EMAIL}
SIGNUPS_ENABLED=${signups:-false}
PHONE_CALLS_ENABLED=${phone_calls:-true}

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
  # Everything else the old file had stays as it was: settings added by hand, by a restore or by
  # --teams-calling, and a model key an older install wrote (new installs never write one).
  [[ -z "$previous" ]] || keep_other_settings "$previous"
  configure_teams_calling
  ENV_FILE="$target"
  umask 022
  chmod 600 "$tmp"
  if [[ "$DRY_RUN" == true && -n "$previous" ]]; then
    # A dry run on an installed server changes nothing; compose is checked against the new file.
    DRY_ENV_FILE="$tmp"
    trap 'rm -f "$DRY_ENV_FILE"' EXIT
    # For the smoke tests: where to leave a copy of the settings a real rerun would write.
    [[ -z "${AGENTZ_DRY_RUN_ENV:-}" ]] || install -m 0600 "$tmp" "$AGENTZ_DRY_RUN_ENV"
    ok "settings checked; ${ENV_FILE} not changed (dry run)"
  else
    [[ -z "$previous" ]] || cp -p "$previous" "${ENV_FILE}.bak.$(date +%Y%m%d%H%M%S)"
    mv -f "$tmp" "$ENV_FILE"
    [[ -z "$previous" ]] || ok "kept the existing secrets and settings (a copy of the old file is saved next to .env)"
    ok "${ENV_FILE} (root only)"
  fi
  rm -f "$previous"

  if [[ "$DRY_RUN" != true && -n "${AGENTZ_TIMEZONE:-}" ]] && command -v timedatectl >/dev/null 2>&1; then
    timedatectl set-timezone "$AGENTZ_TIMEZONE" 2>/dev/null && ok "timezone ${AGENTZ_TIMEZONE}" ||
      warn "unknown timezone '${AGENTZ_TIMEZONE}'; kept $(timedatectl show -p Timezone --value)"
  fi
}

# keep_other_settings FILE: appends FILE's lines whose key the installer doesn't write itself, in
# their order, with the comments just above them. A quoted value over several lines comes along
# whole, blank lines and lines starting with # included.
# Whether TEXT closes QUOTE: the first such quote ends the value, whatever follows it (a # note).
# Inside double quotes \" doesn't count. As restored-env.ts reads it for a restore.
quote_closes() { # quote_closes TEXT QUOTE
  local i
  for ((i = 0; i < ${#1}; i++)); do
    # shellcheck disable=SC1003 # a backslash, not an escaped quote
    if [[ "$2" == '"' && "${1:i:1}" == '\' ]]; then
      i=$((i + 1))
    elif [[ "${1:i:1}" == "$2" ]]; then
      return 0
    fi
  done
  return 1
}

keep_other_settings() {
  local line key keep=false comments="" kept="" quote="" value
  while IFS= read -r line || [[ -n "$line" ]]; do
    if [[ -n "$quote" ]]; then
      [[ "$keep" == true ]] && kept+="${line}"$'\n'
      ! quote_closes "$line" "$quote" || quote=""
    elif [[ "$line" =~ ^[[:space:]]*(export[[:space:]]+)?([A-Za-z_][A-Za-z0-9_]*)[[:space:]]*=[[:space:]]*(.*)$ ]]; then
      key="${BASH_REMATCH[2]}" value="${BASH_REMATCH[3]}"
      if [[ " ${OWN_KEYS} " == *" ${key} "* ]]; then keep=false; else keep=true; fi
      [[ "$keep" == true ]] && kept+="${comments}${line}"$'\n'
      comments=""
      # A value that opens a quote and doesn't close it on this line goes on below.
      if [[ "$value" =~ ^([\"\']) ]]; then
        quote="${BASH_REMATCH[1]}"
        ! quote_closes "${value:1}" "$quote" || quote=""
      fi
    elif [[ "$line" =~ ^[[:space:]]*# ]]; then
      # The installer's own header is written again; any other comment goes with the next setting.
      [[ "$line" == "# Written by the AgentZ installer"* || "$line" == "# Keep a copy of ENCRYPTION_KEY"* || "$line" == "# Kept from the previous settings." ]] || comments+="${line}"$'\n'
    elif [[ -z "${line//[[:space:]]/}" ]]; then
      comments=""
    elif [[ "$keep" == true ]]; then
      kept+="${line}"$'\n'
    fi
  done <"$1"
  [[ -n "$kept" ]] || return 0
  printf '\n# Kept from the previous settings.\n%s' "$kept" >>"$ENV_FILE"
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

# pull_images TAG: downloads TAG's images under the profiles in .env, before .env names TAG, so a
# failed download changes nothing. A teams-calling image that won't download pauses Teams calls only.
IMAGES_PULLED=false
pull_images() {
  [[ "$DRY_RUN" == true ]] && return 0
  apply_teams_hold
  pull_teams_image "$1"
  AGENTZ_IMAGE_TAG="$1" AGENTZ_COMPUTER_IMAGE_TAG="$1" compose pull --quiet || return 1
  IMAGES_PULLED=true
}

# What an update that did not finish says: what happened, where the database is, what to do next.
RETRYING=false UPDATE_BACKUP="" OLDER_INSTALLER=false
update_command() {
  local options="${AGENTZ_VERSION:+AGENTZ_VERSION=${AGENTZ_VERSION} }"
  [[ "$OLDER_INSTALLER" != true ]] || options="AGENTZ_VERSION=${RELEASE_TAG} AGENTZ_FORCE=1 "
  printf 'sudo %sbash %s/install.sh --update' "$options" "$INSTALL_DIR"
}
# start_failed REASON SERVICE...: the services whose log says more
start_failed() {
  local reason="$1" message first
  shift
  message="AgentZ $(display_version "$RELEASE_TAG") did not start properly: ${reason}."
  if [[ "$MODE" != update ]]; then
    fail "${message} To see why: sudo docker compose -p ${PROJECT} logs --tail=80 $*. Then run the installer again; it keeps what is already done."
  fi
  first="$(host_backup way-back "$RELEASE_TAG" 2>/dev/null || true)"
  first="${first:-$UPDATE_BACKUP}"
  message="The update did not finish. ${message} People may not be able to use AgentZ until it does."
  [[ -z "$first" ]] || message+=" The database from before the update is safe in ${first}; keep that file."
  message+=" Next: run this again on the server: $(update_command). If you can still open AgentZ, Try again under Settings > Platform Updates does the same. It saves the database again first and carries on, or only confirms the update if AgentZ is healthy by then. If it stops here twice, delete nothing, and see why with: sudo docker compose -p ${PROJECT} logs --tail=80 $*"
  note_update failed "$message" "$first"
  fail "$message"
}
# Settings > Platform Updates shows how the last update ended, also one started in the terminal.
note_update() { # note_update failed|done [MESSAGE] [BACKUP]
  AGENTZ_DIR="$INSTALL_DIR" bash "${COMPOSE_DIR}/host-updater.sh" note "$1" "$RELEASE_TAG" "${2:-}" "${3:-}" >/dev/null 2>&1 || true
}
api_answers() {
  compose exec -T api node -e "fetch('http://127.0.0.1:3100/health').then(r=>process.exit(r.ok?0:1)).catch(()=>process.exit(1))" >/dev/null 2>&1
}
wait_for_api() {
  for _ in $(seq 1 90); do
    if api_answers; then return 0; fi
    sleep 5
  done
  return 1
}
start_stack() {
  [[ "$IMAGES_PULLED" == true ]] ||
    step "Downloading AgentZ $(display_version "$RELEASE_TAG") (the first download is several GB and takes a few minutes)"
  if [[ "$DRY_RUN" == true ]]; then
    compose config --quiet && ok "compose configuration is valid (dry run, nothing started)"
    return 0
  fi
  [[ "$IMAGES_PULLED" == true ]] || pull_images "$RELEASE_TAG" || fail "could not download the AgentZ $(display_version "$RELEASE_TAG") images. Check the server's internet connection and run the installer again."
  # After the update's backup (an update saves it already), as the old container is replaced next.
  record_teams_hold
  step "Starting AgentZ $(display_version "$RELEASE_TAG")"
  local problem
  if ! compose up -d --no-build --remove-orphans; then
    # Compose gives up on a slow start, and then leaves out what waits for the API.
    if [[ -n "$(compose ps -q --status running api 2>/dev/null || true)" ]]; then
      info "AgentZ is taking longer than usual to start..."
      wait_for_api || start_failed "the api service did not become healthy within 7 minutes" api migrate
      compose up -d --no-build --remove-orphans || start_failed "$(why_not_running)" api worker web
    else
      problem="$(why_not_running)"
      start_failed "$problem" migrate api supervisor
    fi
  fi
  finish_teams_calling
  info "Waiting for AgentZ to report healthy..."
  wait_for_api || start_failed "the api service did not become healthy within 7 minutes" api migrate
  ok "AgentZ is running"
}
why_not_running() {
  local problem
  problem="$(host_backup check "$RELEASE_TAG" 2>/dev/null || true)"
  printf '%s' "${problem:-Docker could not start all of its services}"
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

# Asks for the password full backups are locked with, once. host-backup.sh reads it at its own prompt,
# so it is never in a variable, an argument or a file here.
set_backup_password() {
  local set
  set="$(compose exec -T postgres psql -U agentz -d agentz -tAc \
    'SELECT count(*) FROM platform_backup_settings WHERE "passwordSetAt" IS NOT NULL' 2>/dev/null | tr -d '[:space:]' || true)"
  if [[ "$set" == 1 ]]; then
    ok "full backups already have a password (Settings > Backups)"
    return 0
  fi
  if [[ -n "$TTY" ]] && confirm "Set a backup password now, to back up everything daily? (You can do it later in Settings > Backups)" y; then
    if bash "${COMPOSE_DIR}/host-backup.sh" set-password --daily <"$TTY"; then return 0; fi
  fi
  warn "Full backups are off until you set a password in Settings > Backups."
}

schedule_jobs() {
  step "Scheduling backups${AGENTZ_AUTO_UPDATE:+ and updates}"
  mkdir -p /srv/backups
  if [[ "$MODE" != restore ]]; then set_backup_password; fi
  # Only the database, so there is something from the first night. The first full daily backup that
  # works replaces it for good; see infra/compose/host-backup.sh.
  if [[ ! -f "${INSTALL_DIR}/backup/work/full-backups" ]]; then
    cat >/etc/cron.d/agentz-backup <<EOF
# Daily AgentZ database backup at 02:30, keeping 14 days, until full backups replace it.
30 2 * * * root cd ${INSTALL_DIR} && docker compose -p ${PROJECT} --env-file .env -f infra/compose/docker-compose.prod.yml -f infra/compose/docker-compose.prod.docker.yml -f infra/compose/docker-compose.release.yml exec -T postgres pg_dump -U agentz -Fc agentz > /srv/backups/agentz-\$(date +\\%Y\\%m\\%d).dump 2>>/var/log/agentz-backup.log && AGENTZ_DIR=${INSTALL_DIR} bash ${COMPOSE_DIR}/host-backup.sh tidy
EOF
    ok "daily database-only backup to /srv/backups at 02:30, until the first full daily backup works"
  fi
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
  Backups:          /srv/backups (Settings > Backups)
  Teams calls:      $(teams_summary)
  Update:           sudo bash ${INSTALL_DIR}/install.sh --update"
  umask 077
  [[ "$DRY_RUN" == true && -f "$SUMMARY_FILE" ]] || printf '%s\n' "$lines" >"$SUMMARY_FILE"
  umask 022
  printf '\n%s==========================================%s\n' "$GREEN" "$RESET"
  printf '%s  AgentZ is ready%s\n' "$BOLD" "$RESET"
  printf '%s==========================================%s\n' "$GREEN" "$RESET"
  printf '%s\n' "$lines" | sed 1d
  printf '\n  Sign in at %s, then change the temporary password in Settings.\n' "$AGENTZ_URL"
  printf '  %sThis summary is saved in %s (root only).%s\n\n' "$DIM" "$SUMMARY_FILE" "$RESET"
}

HOST_BACKUP="${COMPOSE_DIR}/host-backup.sh"
host_backup() { AGENTZ_DIR="$INSTALL_DIR" bash "$HOST_BACKUP" "$@"; }
# keep_host_backup THEIRS: going back to a release whose host-backup.sh can't save the database for an
# update or check the server afterwards, this run goes on with the newer one that is here.
keep_host_backup() {
  ! grep -q '^  way-back)' "$1" 2>/dev/null || return 0
  grep -q '^  way-back)' "$HOST_BACKUP" 2>/dev/null ||
    fail "this installer is newer than AgentZ $(display_version "$RELEASE_TAG") and than this server's files, so it can't check the result. Nothing was changed. Use the server's own installer: sudo AGENTZ_VERSION=${RELEASE_TAG} bash ${INSTALL_DIR}/install.sh --update"
  install -d -m 0700 "${INSTALL_DIR}/backup/work"
  cp -f "$HOST_BACKUP" "${INSTALL_DIR}/backup/work/host-backup.newer.sh"
  HOST_BACKUP="${INSTALL_DIR}/backup/work/host-backup.newer.sh"
  # From here on the server has that release's installer, which takes a version it names for a working one.
  OLDER_INSTALLER=true
}

# ---------------------------------------------------------------------------------------------
update_server() {
  [[ "$(id -u)" -eq 0 ]] || fail "run as root: sudo bash ${INSTALL_DIR}/install.sh --update"
  [[ -f "$ENV_FILE" ]] || fail "no AgentZ install found in ${INSTALL_DIR}; run the installer without --update."
  step "Updating AgentZ"
  # One update at a time, however it was started, and none while Settings removes what one left.
  exec 7>"${INSTALL_DIR}/.update.lock"
  flock -w 60 7 || fail "another update is running. Try again when it has finished."
  local previous
  previous="$(env_value AGENTZ_IMAGE_TAG)"
  AGENTZ_URL="$(env_value WEB_ORIGIN)"
  AGENTZ_INSTALL_KEY="$(cat /root/.agentz-install-key 2>/dev/null || true)"
  AGENTZ_INSTALL_USER="$(cat /root/.agentz-install-user 2>/dev/null || echo agentz-installer)"
  [[ -n "$AGENTZ_INSTALL_KEY" ]] || fail "no saved install key; run the installer again to enter one."
  registry_login
  fetch_bundle
  load_teams_calling
  # Before the early exit, so a server picks the host updater up on its next update run.
  install_host_updater
  local installed="$RELEASE_TAG" problem="" checked=0 still
  [[ "$STAY_ON_CURRENT" != true ]] || installed="$previous"
  if [[ "$installed" == "$previous" ]] && [[ "$STAY_ON_CURRENT" == true || "${AGENTZ_FORCE:-}" != 1 ]]; then
    # The settings name a version as soon as its update starts, so they don't show that it worked.
    problem="$(host_backup check "$installed" 2>/dev/null)" || checked=$?
    if ((checked == 0)); then
      # It got healthy after an update stopped waiting for it, so that update ends here.
      if ! host_backup recorded "$installed"; then
        host_backup after-update "$installed" || true
      fi
      RELEASE_TAG="$installed"
      note_update done
      [[ "$STAY_ON_CURRENT" == true ]] || ok "already on the latest release ($(display_version "$installed"))"
      # Nothing newer to install, as on a candidate: --teams-calling still turns the service on or off.
      [[ -n "${AGENTZ_TEAMS_CALLING:-}" ]] && switch_teams_calling
      exit 0
    fi
    problem="${problem:-not all of its services are running}"
    [[ "$STAY_ON_CURRENT" != true ]] ||
      fail "AgentZ $(display_version "$installed") is installed, but it is not running properly: ${problem}. The latest release is older, so nothing was changed. To finish installing this version, run: sudo AGENTZ_VERSION=${installed} bash ${INSTALL_DIR}/install.sh --update"
    RETRYING=true
    warn "AgentZ $(display_version "$installed") is installed, but it is not running properly: ${problem}. Going through the update again."
  fi
  still="Nothing was changed: the server still runs $(display_version "${previous:-unknown}")."
  [[ "$RETRYING" != true ]] || still="Nothing was changed, so AgentZ is still not running properly. Earlier backups are safe in ${AGENTZ_OLD_DUMPS:-/srv/backups}."
  plan_teams_calling "$RELEASE_TAG"
  local copy
  copy="$(mktemp)"
  cp -p "$ENV_FILE" "$copy"
  configure_teams_calling
  step "Downloading AgentZ $(display_version "$RELEASE_TAG")"
  if ! pull_images "$RELEASE_TAG"; then
    cp -p "$copy" "$ENV_FILE"
    rm -f "$copy"
    fail "could not download the AgentZ $(display_version "$RELEASE_TAG") images. ${still} Check the server's internet connection, then run: $(update_command)"
  fi
  rm -f "$copy"
  step "Backing up the database"
  local backup first
  if [[ "$RETRYING" == true ]]; then
    # The try that failed may have left the database stopped.
    compose up -d --no-build --no-deps --wait postgres || warn "the database service did not start"
  fi
  backup="$(host_backup before-update "$RELEASE_TAG")" || fail "the database could not be backed up, so the update did not go on. ${still} Check the free disk space (df -h /srv) and that the database runs (sudo docker compose -p ${PROJECT} logs --tail=80 postgres), then run: $(update_command)"
  ok "database backed up to ${backup}"
  UPDATE_BACKUP="$backup"
  if [[ "$RETRYING" == true ]]; then
    # Settings shows the last file named here.
    first="$(host_backup way-back "$RELEASE_TAG" || true)"
    [[ -z "$first" || "$first" == "$backup" ]] || ok "to go back, use the database backed up to ${first} before the first try"
  fi
  # Before .env names the new release, so the two never disagree.
  record_teams_hold
  sed -i -E "s/^AGENTZ_IMAGE_TAG=.*/AGENTZ_IMAGE_TAG=${RELEASE_TAG}/; s/^AGENTZ_COMPUTER_IMAGE_TAG=.*/AGENTZ_COMPUTER_IMAGE_TAG=${RELEASE_TAG}/; s/^GIT_SHA=.*/GIT_SHA=${RELEASE_COMMIT}/" "$ENV_FILE"
  # Servers installed before 26.1231.1 have their extra sign-in addresses under a name nothing reads.
  if [[ -z "$(env_value AGENTZ_EXTRA_AUTH_ORIGINS)" && -n "$(env_value EXTRA_AUTH_ORIGINS)" ]]; then
    set_env_value AGENTZ_EXTRA_AUTH_ORIGINS "$(env_value EXTRA_AUTH_ORIGINS)"
    set_env_value EXTRA_AUTH_ORIGINS ""
    ok "extra sign-in addresses moved to AGENTZ_EXTRA_AUTH_ORIGINS, where AgentZ reads them"
  fi
  download_apps
  start_stack
  [[ "$DRY_RUN" == true ]] || problem="$(host_backup wait "$RELEASE_TAG" 2>/dev/null)" ||
    start_failed "${problem:-not all of its services are running}" api worker web supervisor caddy
  # Older versions stay unless this one is confirmed healthy; see infra/compose/host-backup.sh.
  if host_backup after-update "$RELEASE_TAG"; then
    docker image prune -f >/dev/null 2>&1 || true
  else
    warn "older versions of AgentZ were kept; Settings > Backups shows their size"
  fi
  note_update done
  [[ "$OLDER_INSTALLER" != true ]] || rm -f "$HOST_BACKUP"
  if [[ "$RETRYING" == true ]]; then
    ok "the update is finished: AgentZ $(display_version "$RELEASE_TAG") is running and healthy"
  else
    ok "updated from $(display_version "${previous:-unknown}") to $(display_version "$RELEASE_TAG")"
  fi
}

# Restores RESTORE_FILE with host-backup.sh, which checks the file and the server before it changes
# anything, and asks for the backup password at its own prompt.
restore_backup() {
  local options=()
  step "Restoring the backup"
  if [[ "$DRY_RUN" == true ]]; then
    ok "skipped (dry run)"
    return 0
  fi
  [[ "$ASSUME_YES" == true ]] && options+=(--yes)
  [[ -n "${AGENTZ_RESTORE_SOURCE:-}" ]] && options+=(--source "$AGENTZ_RESTORE_SOURCE")
  trap - ERR
  if [[ -n "$TTY" ]]; then
    exec bash "${COMPOSE_DIR}/host-backup.sh" restore "$RESTORE_FILE" "${options[@]}" <"$TTY"
  fi
  exec bash "${COMPOSE_DIR}/host-backup.sh" restore "$RESTORE_FILE" "${options[@]}" <&3
}

main() {
  printf '\n%sAgentZ server installer%s\n' "$BOLD" "$RESET"
  if [[ "$MODE" == update ]]; then
    update_server
    return
  fi
  if [[ "$TEAMS_SWITCH" == true && "$MODE" == install && -f "$ENV_FILE" ]]; then
    load_teams_calling
    switch_teams_calling
    return
  fi
  if [[ "$MODE" == restore ]]; then
    # Kept for the backup password, so nothing that runs first can read it.
    exec 3<&0 </dev/null
    if [[ -f "$ENV_FILE" && -f "${COMPOSE_DIR}/host-backup.sh" && -n "$(compose ps --status running -q api 2>/dev/null || true)" ]]; then
      restore_backup
      return
    fi
  fi
  preflight
  if [[ "$DRY_RUN" != true ]]; then install_dependencies; fi
  gather_answers
  # Before anything is downloaded or written: a server whose keys are missing stops here.
  read_secrets
  registry_login
  fetch_bundle
  load_teams_calling
  plan_teams_calling "$RELEASE_TAG"
  write_env
  install_host_updater
  download_apps
  start_stack
  if [[ "$MODE" != restore ]]; then bootstrap_admin; fi
  if [[ "$DRY_RUN" != true ]]; then schedule_jobs; fi
  if [[ "$MODE" == restore ]]; then
    restore_backup
  else
    write_summary
  fi
}

# On one line, so bash has read the exit before an update writes a new version over this file.
main; exit
