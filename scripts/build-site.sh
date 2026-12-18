#!/usr/bin/env bash
# Build the Jekyll site for one deployment target.
#
# Usage: TARGET=dev|prod scripts/build-site.sh
#
#   prod  JEKYLL_ENV=production, real .htaccess, robots.txt, ads.txt,
#         Matomo and AdSense included.
#   dev   JEKYLL_ENV=development with _config.dev.yml (dev URL), dev .htaccess
#         (noindex, no www redirect), robots.txt that disallows everything,
#         no ads.txt. Matomo and AdSense are left out by the templates.
#
# The absolute path of the built site is printed on the last stdout line.

set -euo pipefail

# Paths like /haus-und-garten/kühnle-waiko/ need a UTF-8 locale.
export LANG="${LANG:-C.UTF-8}"
export LC_ALL="${LC_ALL:-${LANG}}"

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "${repo_root}"

target="${TARGET:-}"
site_dir="${repo_root}/_site"

case "${target}" in
  prod)
    JEKYLL_ENV=production bundle exec jekyll build --destination "${site_dir}" >&2
    ;;
  dev)
    JEKYLL_ENV=development bundle exec jekyll build \
      --config _config.yml,_config.dev.yml \
      --destination "${site_dir}" >&2
    cp scripts/dev.htaccess "${site_dir}/.htaccess"
    printf 'User-agent: *\nDisallow: /\n' > "${site_dir}/robots.txt"
    rm -f "${site_dir}/ads.txt"
    ;;
  *)
    echo "TARGET must be 'dev' or 'prod'" >&2
    exit 1
    ;;
esac

if [[ ! -f "${site_dir}/.htaccess" ]]; then
  echo "Built site is missing its .htaccess" >&2
  exit 1
fi
if [[ ! -f "${site_dir}/index.html" ]]; then
  echo "Built site is missing index.html" >&2
  exit 1
fi

echo "${site_dir}"
