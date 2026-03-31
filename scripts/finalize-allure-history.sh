#!/usr/bin/env bash

set -euo pipefail

allure_history_dir="${ALLURE_HISTORY_DIR:-allure-history}"
keep_reports="${ALLURE_KEEP_REPORTS:-20}"
run_number="${GITHUB_RUN_NUMBER:-0}"
current_report_dir="${allure_history_dir}/${run_number}"

mkdir -p "$allure_history_dir"
touch "${allure_history_dir}/.nojekyll"

if [[ -f "${current_report_dir}/index.html" ]]; then
  cat > "${allure_history_dir}/index.html" <<EOF
<!DOCTYPE html>
<meta charset="utf-8">
<meta http-equiv="refresh" content="0; URL=${run_number}/index.html">
<meta http-equiv="Pragma" content="no-cache">
<meta http-equiv="Expires" content="0">
EOF
fi

report_dirs="$(
  find "${allure_history_dir}" -mindepth 1 -maxdepth 1 -type d -exec basename {} \; \
    | grep -E '^[0-9]+$' \
    | sort -n || true
)"

if [[ -n "${report_dirs}" ]]; then
  report_count="$(printf '%s\n' "${report_dirs}" | wc -l | tr -d ' ')"
else
  report_count=0
fi

if (( report_count > keep_reports )); then
  remove_count=$((report_count - keep_reports))
  printf '%s\n' "${report_dirs}" | head -n "${remove_count}" | while IFS= read -r old_report; do
    rm -rf "${allure_history_dir}/${old_report}"
  done
fi
