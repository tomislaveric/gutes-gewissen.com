#!/usr/bin/env bash
# Safely sync the staged site artifact to the configured remote webroot.
#
# Required environment:
#   STAGING_DIR             absolute path to the built site directory (_site)
#   DEPLOY_SSH_HOST         shared-host SSH hostname
#   DEPLOY_SSH_USER         SSH account username
#   DEPLOY_SSH_PASSWORD     SSH account password
#   DEPLOY_REMOTE_PATH      existing dedicated absolute site webroot
#   DEPLOY_SSH_PORT         SSH port
#
# Optional:
#   DRY_RUN=true            only list what rsync would change or delete
#
# The script never prints secret values. It validates configuration, pins the
# host key via ssh-keyscan, verifies the remote directory, then runs
# `rsync -az --delete` scoped to the validated webroot only. `sshpass` must be
# installed and SSH password authentication must be enabled by the host.

set -euo pipefail

fail() {
  echo "::error::$1" >&2
  exit 1
}

require() {
  local name="$1"
  if [[ -z "${!name:-}" ]]; then
    fail "Missing required configuration: ${name}"
  fi
}

require STAGING_DIR
require DEPLOY_SSH_HOST
require DEPLOY_SSH_USER
require DEPLOY_SSH_PASSWORD
require DEPLOY_REMOTE_PATH
require DEPLOY_SSH_PORT
if ! command -v sshpass >/dev/null 2>&1; then
  fail "sshpass is required for password-based SSH authentication"
fi

if [[ ! -d "${STAGING_DIR}" ]]; then
  fail "Staging directory does not exist: ${STAGING_DIR}"
fi

if [[ ! "${DEPLOY_SSH_PORT}" =~ ^[0-9]+$ ]] || (( DEPLOY_SSH_PORT < 1 || DEPLOY_SSH_PORT > 65535 )); then
  fail "DEPLOY_SSH_PORT must be a valid port number"
fi

remote_path="${DEPLOY_REMOTE_PATH}"
# Reject non-absolute paths, the filesystem root, traversal components, and the
# bare home directory so --delete can never target a broad or unintended path.
if [[ "${remote_path}" != /* ]]; then
  fail "DEPLOY_REMOTE_PATH must be an absolute path"
fi
if [[ "${remote_path}" == *".."* ]]; then
  fail "DEPLOY_REMOTE_PATH must not contain traversal components"
fi
normalized="${remote_path%/}"
if [[ -z "${normalized}" ]]; then
  fail "DEPLOY_REMOTE_PATH must not be the filesystem root"
fi
workdir="$(mktemp -d)"
cleanup() {
  rm -rf "${workdir}"
}
trap cleanup EXIT

known_hosts="${workdir}/known_hosts"

# Pin the host key; never disable strict host-key checking globally.
if ! ssh-keyscan -p "${DEPLOY_SSH_PORT}" -H "${DEPLOY_SSH_HOST}" > "${known_hosts}" 2>/dev/null; then
  fail "ssh-keyscan failed for ${DEPLOY_SSH_HOST}:${DEPLOY_SSH_PORT}"
fi
if [[ ! -s "${known_hosts}" ]]; then
  fail "ssh-keyscan returned no host key for ${DEPLOY_SSH_HOST}:${DEPLOY_SSH_PORT}"
fi

ssh_opts=(
  -o "UserKnownHostsFile=${known_hosts}"
  -o "StrictHostKeyChecking=yes"
  -o "PubkeyAuthentication=no"
  -o "PreferredAuthentications=password,keyboard-interactive"
  -o "BatchMode=no"
  -p "${DEPLOY_SSH_PORT}"
)

remote="${DEPLOY_SSH_USER}@${DEPLOY_SSH_HOST}"
export SSHPASS="${DEPLOY_SSH_PASSWORD}"
unset DEPLOY_SSH_PASSWORD

ssh_command=(sshpass -e ssh "${ssh_opts[@]}")

# Verify authentication and reject the account's home directory before
# checking the target. The directory is never created automatically.
if ! remote_home="$("${ssh_command[@]}" "${remote}" 'printf %s "$HOME"')"; then
  fail "SSH password authentication or connectivity failed for ${remote}"
fi
if [[ -z "${remote_home}" ]]; then
  fail "Could not determine the remote home directory"
fi
if [[ "${normalized}" == "${remote_home%/}" ]]; then
  fail "DEPLOY_REMOTE_PATH must be a dedicated directory, not the home directory"
fi

if ! "${ssh_command[@]}" "${remote}" "test -d $(printf '%q' "${normalized}")"; then
  fail "Remote site webroot does not exist or cannot be accessed: ${normalized}"
fi

rsync_opts=(-az --delete)
if [[ "${DRY_RUN:-false}" == "true" ]]; then
  rsync_opts+=(--dry-run --itemize-changes)
  echo "DRY RUN: listing changes for ${remote}:${normalized}/ without writing anything"
else
  echo "Syncing site artifact to ${remote}:${normalized}/"
fi
rsync "${rsync_opts[@]}" \
  -e "sshpass -e ssh ${ssh_opts[*]}" \
  "${STAGING_DIR}/" \
  "${remote}:${normalized}/"

if [[ "${DRY_RUN:-false}" == "true" ]]; then
  echo "Dry run complete. Lines starting with '*deleting' would be removed from the server."
  exit 0
fi

quoted_path="$(printf '%q' "${normalized}")"
permission_command="find ${quoted_path} -type d -exec chmod 755 {} + && find ${quoted_path} -type f -exec chmod 644 {} +"
if ! "${ssh_command[@]}" "${remote}" "${permission_command}"; then
  fail "Could not normalize permissions in the remote site webroot"
fi

echo "Site deployment complete."
