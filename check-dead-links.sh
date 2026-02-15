#!/usr/bin/env bash
set -euo pipefail

# Check repository links without downloading full files.
# - Extracts http/https URLs from markdown/html/txt files
# - Probes with HEAD
# - Falls back to GET range 0-0 for servers that block/limit HEAD
# - Prints broken links with source locations

JOBS="${JOBS:-16}"
MAX_TIME="${MAX_TIME:-12}"
CONNECT_TIMEOUT="${CONNECT_TIMEOUT:-5}"
VERBOSE="${VERBOSE:-0}"

usage() {
  cat <<USAGE
Usage: $(basename "$0") [path]

Environment variables:
  JOBS             Parallel checks (default: 16)
  MAX_TIME         curl --max-time seconds (default: 12)
  CONNECT_TIMEOUT  curl --connect-timeout seconds (default: 5)
  VERBOSE          1 to print all URL statuses (default: 0)

Exit codes:
  0 if no broken links found
  1 if any broken links found
USAGE
}

if [[ "${1:-}" == "-h" || "${1:-}" == "--help" ]]; then
  usage
  exit 0
fi

ROOT="${1:-.}"
if [[ ! -d "$ROOT" ]]; then
  echo "error: path is not a directory: $ROOT" >&2
  exit 2
fi

if ! command -v curl >/dev/null 2>&1; then
  echo "error: curl is required" >&2
  exit 2
fi

TMPDIR="$(mktemp -d)"
trap 'rm -rf "$TMPDIR"' EXIT

RAW="$TMPDIR/raw.txt"
OCC="$TMPDIR/occ.tsv"
URLS="$TMPDIR/urls.txt"
RESULTS="$TMPDIR/results.tsv"
BROKEN="$TMPDIR/broken.tsv"
BLOCKED="$TMPDIR/blocked.tsv"

cd "$ROOT"

# Keep original source location (file + line + url).
URL_RE="https?://[^[:space:]]+"

if command -v rg >/dev/null 2>&1; then
  rg -nHo --glob '*.md' --glob '*.markdown' --glob '*.html' --glob '*.htm' --glob '*.txt' \
    "$URL_RE" . > "$RAW" || true
else
  # Fallback when ripgrep is unavailable.
  find . -type f \( -name '*.md' -o -name '*.markdown' -o -name '*.html' -o -name '*.htm' -o -name '*.txt' \) \
    -print0 \
    | xargs -0 grep -nEo "$URL_RE" > "$RAW" || true
fi

if [[ ! -s "$RAW" ]]; then
  echo "No URLs found."
  exit 0
fi

awk -F':' '
{
  file=$1
  line=$2
  url=substr($0,index($0,$3))
  sub(/<.*$/, "", url)
  gsub(/[[:space:]]+$/, "", url)
  gsub(/[][`>\"),.;:]+$/, "", url)
  gsub(/[][`>\"),.;:]+$/, "", url)
  if (url ~ /^https?:\/\//) {
    print file "\t" line "\t" url
  }
}
' "$RAW" > "$OCC"

cut -f3 "$OCC" | sort -u > "$URLS"

check_one() {
  local url="$1"
  local hcode heff gcode geff status

  hcode="000"
  heff="$url"
  if h=$(curl -sSIL -o /dev/null -w '%{http_code}\t%{url_effective}' \
      --max-time "$MAX_TIME" --connect-timeout "$CONNECT_TIMEOUT" "$url" 2>/dev/null); then
    hcode="${h%%$'\t'*}"
    heff="${h#*$'\t'}"
  fi

  gcode=""
  geff=""
  if [[ "$hcode" == "000" || "$hcode" == "403" || "$hcode" == "405" || "$hcode" == "429" ]]; then
    if g=$(curl -sSL -r 0-0 -o /dev/null -w '%{http_code}\t%{url_effective}' \
        --max-time "$MAX_TIME" --connect-timeout "$CONNECT_TIMEOUT" "$url" 2>/dev/null); then
      gcode="${g%%$'\t'*}"
      geff="${g#*$'\t'}"
    else
      gcode="000"
      geff="$url"
    fi
  fi

  status="BROKEN"
  if [[ "$hcode" =~ ^[23][0-9][0-9]$ || "$gcode" =~ ^[23][0-9][0-9]$ ]]; then
    status="OK"
  elif [[ "$hcode" == "403" || "$hcode" == "429" || "$gcode" == "403" || "$gcode" == "429" ]]; then
    # Could be anti-bot/rate-limit, not necessarily a dead link.
    status="BLOCKED"
  fi

  printf '%s\t%s\t%s\t%s\t%s\t%s\n' "$status" "$hcode" "$heff" "$gcode" "$geff" "$url"
}

export MAX_TIME CONNECT_TIMEOUT
export -f check_one

: > "$RESULTS"
i=0
while IFS= read -r url; do
  {
    check_one "$url"
  } >> "$RESULTS" &
  i=$((i+1))
  if (( i % JOBS == 0 )); then
    wait
  fi
done < "$URLS"
wait

awk -F'\t' '$1=="BROKEN" {print}' "$RESULTS" | sort -u > "$BROKEN" || true
awk -F'\t' '$1=="BLOCKED" {print}' "$RESULTS" | sort -u > "$BLOCKED" || true

TOTAL_URLS="$(wc -l < "$URLS" | tr -d ' ')"
BROKEN_COUNT="$(wc -l < "$BROKEN" | tr -d ' ')"
BLOCKED_COUNT="$(wc -l < "$BLOCKED" | tr -d ' ')"

echo "Checked $TOTAL_URLS unique URLs"
echo "Broken:  $BROKEN_COUNT"
echo "Blocked: $BLOCKED_COUNT"

if [[ "$VERBOSE" == "1" ]]; then
  echo
  echo "All checked links:"
  awk -F'\t' '{ printf "- %s (status:%s HEAD:%s GET:%s)\n", $6, $1, $2, ($4==""?"-":$4) }' "$RESULTS" | sort -u
fi

awk -F'\t' '
NR==FNR { broken[$6]=1; next }
{
  key=$3
  if (key in broken) {
    print $1":"$2"\t"$3
  }
}
' "$BROKEN" "$OCC" | sort -u > "$TMPDIR/broken_locations.tsv"

awk -F'\t' '
NR==FNR { blocked[$6]=1; next }
{
  key=$3
  if (key in blocked) {
    print $1":"$2"\t"$3
  }
}
' "$BLOCKED" "$OCC" | sort -u > "$TMPDIR/blocked_locations.tsv"

if [[ -s "$BROKEN" ]]; then
  echo
  echo "Broken links:"
  awk -F'\t' '{ printf "- %s (HEAD:%s GET:%s)\n", $6, $2, ($4==""?"-":$4) }' "$BROKEN"

  if [[ -s "$TMPDIR/broken_locations.tsv" ]]; then
    echo
    echo "Locations:"
    awk -F'\t' '{ printf "- %s -> %s\n", $2, $1 }' "$TMPDIR/broken_locations.tsv"
  fi

fi

if [[ -s "$BLOCKED" ]]; then
  echo
  echo "Blocked (rate-limited/access-limited) links:"
  awk -F'\t' '{ printf "- %s (HEAD:%s GET:%s)\n", $6, $2, ($4==""?"-":$4) }' "$BLOCKED"
  if [[ -s "$TMPDIR/blocked_locations.tsv" ]]; then
    echo
    echo "Blocked locations:"
    awk -F'\t' '{ printf "- %s -> %s\n", $2, $1 }' "$TMPDIR/blocked_locations.tsv"
  fi
fi

if [[ -s "$BROKEN" ]]; then
  exit 1
fi

echo

echo "No broken links found."
exit 0
