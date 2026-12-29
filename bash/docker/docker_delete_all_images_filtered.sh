#!/usr/bin/env bash
set -euo pipefail

# ──────────────────────────────────────────────
# Guard Clause: DRY_RUN must be first argument
# ──────────────────────────────────────────────
if [[ "$#" -lt 1 || ( "$1" != "true" && "$1" != "false" ) ]]; then
  echo "usage: $0 <Dry run: true/false. Mandatory> <List of image IDs (full or prefix) to keep. Deletes all images if empty>"
  exit 1
fi

DRY_RUN="$1"
shift
KEEP_IDS=("$@")

log() { printf '%s\n' "[$(date +'%F %T')] $*"; }

# ──────────────────────────────────────────────
# Normalize KEEP IDS (strip sha256:) and dedupe
# ──────────────────────────────────────────────
KEEP_IDS_NORM=()
for k in "${KEEP_IDS[@]:-}"; do
  # strip sha256: if provided
  k="${k#sha256:}"
  # accept only hex-ish prefixes (4..64) to avoid weird grep/awk surprises
  if [[ "$k" =~ ^[0-9a-fA-F]{4,64}$ ]]; then
    KEEP_IDS_NORM+=("${k,,}")  # force lowercase
  else
    log "WARNING: Ignoring non-hex keep token: '$k'"
  fi
done

mapfile -t KEEP_IDS_NORM < <(printf '%s\n' "${KEEP_IDS_NORM[@]}" | awk 'NF' | sort -u)

log "Keeping image IDs: ${KEEP_IDS_NORM[*]:-<none>}"
[[ "$DRY_RUN" == "true" ]] && log "DRY RUN mode enabled (no deletions)."


# ──────────────────────────────────────────────
# Remove all containers first
# ──────────────────────────────────────────────
mapfile -t ALL_CONTAINERS < <(docker ps -aq)

if (( ${#ALL_CONTAINERS[@]} > 0 )); then
  log "Stopping & removing all containers (${#ALL_CONTAINERS[@]})..."

  if [[ "$DRY_RUN" == "true" ]]; then
    docker ps -a
  else
    docker rm -f "${ALL_CONTAINERS[@]}" >/dev/null
  fi
else
  log "No containers to remove."
fi


# ──────────────────────────────────────────────
# Get Full & Short Image IDs
# ──────────────────────────────────────────────
mapfile -t ALL_IMG_FULL  < <(docker images -aq --no-trunc | sort -u)
mapfile -t ALL_IMG_SHORT < <(docker images -aq | sort -u)

declare -A FULL2SHORT=()
for s in "${ALL_IMG_SHORT[@]}"; do
  for f in "${ALL_IMG_FULL[@]}"; do
    if [[ "$f" == sha256:"$s"* ]]; then
      f_n="${f#sha256:}"
      FULL2SHORT["$f_n"]="$s"
      break
    fi
  done
done


# ──────────────────────────────────────────────
# Build a clean list of all FULL IDs (hex only)
# ──────────────────────────────────────────────
tmp_all="$(mktemp)"
tmp_keep="$(mktemp)"
trap 'rm -f "$tmp_all" "$tmp_keep"' EXIT

printf '%s\n' "${ALL_IMG_FULL[@]}" \
  | sed 's/^sha256://' \
  | awk 'NF' \
  | sort -u > "$tmp_all"

# Fix CRLF line endings if file edited on Windows
sed -i 's/\r$//' "$tmp_all"


# ──────────────────────────────────────────────
# Resolve KEEP prefixes to full image IDs
# ──────────────────────────────────────────────
KEEP_RESOLVED=()
for kid in "${KEEP_IDS_NORM[@]:-}"; do
  # IMPORTANT: prefix-match correctly (no -F because ^ would be literal)
  hits="$(awk -v p="$kid" 'index($0,p)==1' "$tmp_all" || true)"

  if [[ -z "$hits" ]]; then
    log "WARNING: Keep ID prefix '${kid}' not found locally. It won't protect anything."
  else
    while IFS= read -r h; do
      [[ -n "$h" ]] && KEEP_RESOLVED+=("$h")
    done <<< "$hits"
  fi
done

mapfile -t KEEP_RESOLVED < <(printf '%s\n' "${KEEP_RESOLVED[@]:-}" | sort -u)
printf '%s\n' "${KEEP_RESOLVED[@]:-}" > "$tmp_keep"


# ──────────────────────────────────────────────
# Compute images to delete: ALL MINUS KEEP
# ──────────────────────────────────────────────
mapfile -t TO_DELETE_FULL < <(comm -23 "$tmp_all" "$tmp_keep")

if (( ${#TO_DELETE_FULL[@]} > 0 )); then
  log "Images to delete: ${#TO_DELETE_FULL[@]}"

  if [[ "$DRY_RUN" == "true" ]]; then
    for f in "${TO_DELETE_FULL[@]}"; do
      short="${FULL2SHORT[$f]:-${f:0:12}}"
      printf '  - %s (short: %s)\n' "$f" "$short"
    done
  else
    prefixed=()
    for f in "${TO_DELETE_FULL[@]}"; do
      prefixed+=("sha256:$f")
    done
    docker rmi -f "${prefixed[@]}" || true
  fi

else
  log "No images to delete."
fi


# ──────────────────────────────────────────────
# Prune dangling caches
# ──────────────────────────────────────────────
if [[ "$DRY_RUN" == "true" ]]; then
  log "Would run: docker image prune -f"
  log "Would run: docker builder prune -f"
else
  log "Pruning dangling images and build cache..."
  docker image prune -f >/dev/null || true
  docker builder prune -f >/dev/null || true
fi

log "Done."
