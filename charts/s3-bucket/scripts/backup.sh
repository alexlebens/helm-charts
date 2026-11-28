#!/usr/bin/env bash
set -eo pipefail

send_ntfy() {
  title="$1"
  priority="$2"
  message="$3"

  if [ "${NTFY_ENABLED}" != "true" ] || [ -z "${NTFY_URL:-}" ]; then
    return 0
  fi

  if [ -n "${NTFY_TOKEN:-}" ]; then
    wget -qO- --header "Authorization: Bearer ${NTFY_TOKEN}" --header "Title: ${title}" --header "Priority: ${priority}" --post-data "${message}" "${NTFY_URL}"
  else
    wget -qO- --header "Title: ${title}" --header "Priority: ${priority}" --post-data "${message}" "${NTFY_URL}"
  fi
}

# --- ${MODE} Phase ---
INCLUDE_FROM_FLAG=""
if [ "${BACKUP_LATEST_ONLY:-false}" = "true" ]; then
  rclone lsf "src:${SRC_BUCKET}" \
    --s3-no-check-bucket \
    --recursive \
    --files-only \
    --include "**/base/*/backup.info" \
    > /tmp/rclone-base-backups.txt

  sort /tmp/rclone-base-backups.txt | awk -F'/base/' 'NF==2 {
    split($2, parts, "/");
    latest[$1] = parts[1];
  } END {
    for (p in latest) {
      print p "/base/" latest[p] "/**";
    }
  }' > /tmp/rclone-latest-includes.txt

  INCLUDE_FROM_FLAG="--include-from=/tmp/rclone-latest-includes.txt"
fi

set +e
# shellcheck disable=SC2086
rclone "${MODE}" \
  "src:${SRC_BUCKET}" \
  "dest:${DEST_BUCKET}" \
  --s3-no-check-bucket \
  ${RCLONE_EXCLUDE_FLAGS} \
  ${BACKUP_MAX_AGE:+--max-age "${BACKUP_MAX_AGE}"} \
  ${INCLUDE_FROM_FLAG} \
  --verbose 2>&1 | tee /tmp/rclone-sync.log
sync_res=$?
set -e

if [ "${NTFY_ENABLED}" = "true" ]; then
  STATS=$(grep "Transferred:" /tmp/rclone-sync.log | tail -n 2 || true)
  DATA_TRANS=$(echo "${STATS}" | head -n 1 | sed 's/.*Transferred:[ \t]*//')
  if [ -z "${DATA_TRANS}" ]; then DATA_TRANS="Unknown"; fi

  if [ ${sync_res} -eq 0 ]; then
    send_ntfy "✅ ${JOB_TYPE_TITLE}Backup - ${SRC_BUCKET} - ${BACKUP_NAME}" "3" "Job for ${BACKUP_NAME} transferred: ${DATA_TRANS}"
  else
    send_ntfy "🚨 ${JOB_TYPE_TITLE}Backup - ${SRC_BUCKET} - ${BACKUP_NAME}" "4" "Job for ${BACKUP_NAME} failed, transferred: ${DATA_TRANS}"
    exit ${sync_res}
  fi
else
  if [ ${sync_res} -ne 0 ]; then exit ${sync_res}; fi
fi

if [ "${PRUNE_ENABLED}" = "true" ]; then
  # --- Prune Phase ---
  set +e
  rclone delete \
    "dest:${DEST_BUCKET}" \
    --min-age "${PRUNE_AGE}" \
    --verbose 2>&1 | tee /tmp/rclone-prune.log
  prune_res=$?
  set -e

  if [ "${NTFY_ENABLED}" = "true" ]; then
    STATS=$(grep "Deleted:" /tmp/rclone-prune.log | tail -n 1 || true)
    # shellcheck disable=SC2001
    FILES_PRUNED=$(echo "${STATS}" | sed 's/.*Deleted:[ \t]*//')
    if [ -z "${FILES_PRUNED}" ]; then
      DELETED_COUNT=$(grep -c ": Deleted$" /tmp/rclone-prune.log || true)
      FILES_PRUNED="${DELETED_COUNT} files"
    fi

    if [ ${prune_res} -eq 0 ]; then
      send_ntfy "✅ Prune - ${SRC_BUCKET} - ${BACKUP_NAME}" "3" "Job for ${BACKUP_NAME} pruned: ${FILES_PRUNED}"
    else
      send_ntfy "🚨 Prune - ${SRC_BUCKET} - ${BACKUP_NAME}" "4" "Job for ${BACKUP_NAME} failed, pruned: ${FILES_PRUNED}"
    fi
  fi

  exit ${prune_res}
fi
