#!/usr/bin/env bash

set -euo pipefail

gh_pages_dir="${GH_PAGES_DIR:-gh-pages}"
allure_history_dir="${ALLURE_HISTORY_DIR:-allure-history}"
allure_results_dir="${ALLURE_RESULTS_DIR:-target/allure-results}"
report_name="${ALLURE_REPORT_NAME:-Allure Cargo Test Example}"
run_number="${GITHUB_RUN_NUMBER:-0}"
run_id="${GITHUB_RUN_ID:-$run_number}"
github_server_url="${GITHUB_SERVER_URL:-https://github.com}"
repo_slug="${GITHUB_REPOSITORY:-}"
repo_owner="${GITHUB_REPOSITORY_OWNER:-}"
repo_name="${repo_slug##*/}"

if [[ -n "${GITHUB_PAGES_URL:-}" ]]; then
  pages_url="${GITHUB_PAGES_URL}"
elif [[ -n "$repo_owner" && -n "$repo_name" ]]; then
  if [[ "$repo_name" == "${repo_owner}.github.io" ]]; then
    pages_url="https://${repo_owner}.github.io"
  else
    pages_url="https://${repo_owner}.github.io/${repo_name}"
  fi
else
  pages_url=""
fi

report_url="${pages_url:+${pages_url}/${run_number}}"
build_url="${repo_slug:+${github_server_url}/${repo_slug}/actions/runs/${run_id}}"

mkdir -p "$gh_pages_dir"
rm -rf "$allure_history_dir"
mkdir -p "$allure_history_dir"
cp -R "${gh_pages_dir}/." "${allure_history_dir}/" 2>/dev/null || true

rm -rf "$allure_results_dir"
mkdir -p "$allure_results_dir" "${allure_history_dir}/last-history"

cat > "${allure_results_dir}/executor.json" <<EOF
{
  "name": "GitHub Actions",
  "type": "github",
  "reportName": "${report_name}",
  "url": "${pages_url}",
  "reportUrl": "${report_url}",
  "buildUrl": "${build_url}",
  "buildName": "GitHub Actions Run #${run_id}",
  "buildOrder": ${run_number}
}
EOF
