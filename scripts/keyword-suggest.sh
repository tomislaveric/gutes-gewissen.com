#!/usr/bin/env bash
# Collects Google Autocomplete suggestions (German, Germany) for seed keywords.
# Autocomplete shows what people really type; it has no search volumes,
# but the order of suggestions roughly follows popularity.
#
# Usage:
#   scripts/keyword-suggest.sh "nachhaltige mode" "nachhaltige geschenke" > keywords.csv
#   scripts/keyword-suggest.sh -f seeds.txt > keywords.csv      # one seed per line
#   EXPAND=az scripts/keyword-suggest.sh "fair fashion"         # also seed + a..z
#
# Output (CSV): seed,expansion,rank,suggestion
# Sends only the seed keywords to Google, nothing else.
set -euo pipefail

seeds=()
if [[ "${1:-}" == "-f" ]]; then
  while IFS= read -r line; do [[ -n "$line" && "$line" != \#* ]] && seeds+=("$line"); done < "$2"
else
  seeds=("$@")
fi
[[ ${#seeds[@]} -gt 0 ]] || { echo "usage: $0 <seed>... | -f seeds.txt" >&2; exit 1; }

# Intent modifiers that matter for a shop directory.
modifiers=(erfahrungen seriös test vergleich günstig marken shop online kaufen deutschland damen herren männer frauen kinder gutschein alternative)
[[ "${EXPAND:-}" == "az" ]] && modifiers+=(a b c d e f g h i j k l m n o p q r s t u v w x y z)

suggest() {
  local q
  q=$(python3 -I -c 'import sys,urllib.parse;print(urllib.parse.quote(sys.argv[1]))' "$1")
  curl -s --max-time 10 -A "Mozilla/5.0" \
    "https://suggestqueries.google.com/complete/search?client=firefox&hl=de&gl=de&q=$q" \
  | python3 -I -c 'import sys,json
try: print("\n".join(json.load(sys.stdin)[1]))
except Exception: pass'
}

echo "seed,expansion,rank,suggestion"
for seed in "${seeds[@]}"; do
  for exp in "" "${modifiers[@]}"; do
    query="$seed${exp:+ $exp}"
    rank=0
    while IFS= read -r s; do
      [[ -z "$s" ]] && continue
      rank=$((rank + 1))
      printf '"%s","%s",%d,"%s"\n' "$seed" "$exp" "$rank" "${s//\"/\"\"}"
    done < <(suggest "$query")
    sleep 0.3
  done
done
