#!/usr/bin/env bash
# Sourceable helper — upserts a GitLab Merge Request note identified by a unique HTML tag.
#
# Expected variables (set before calling):
#   GITLAB_TOKEN   — GitLab API token
#   CI_API_V4_URL  — GitLab API v4 base URL (e.g. https://gitlab.alexlebens.dev/api/v4)
#   CI_PROJECT_ID  — GitLab project ID
#   MR_IID         — Merge request IID
#
# Usage:
#   source pr-comment-upsert.sh
#   upsert_pr_comment "<tag>" "<body>"

upsert_pr_comment() {
  local TAG="$1"
  local BODY="$2"
  local NOTES_URL="${CI_API_V4_URL}/projects/${CI_PROJECT_ID}/merge_requests/${MR_IID}/notes"

  local EXISTING_NOTE_ID
  EXISTING_NOTE_ID=$(curl -sS -H "PRIVATE-TOKEN: ${GITLAB_TOKEN}" "${NOTES_URL}?per_page=100" \
    | jq -r --arg tag "${TAG}" 'if type == "array" then .[] | select((.body? // "") | contains($tag)) | .id else empty end' 2>/dev/null | head -n 1 || true)

  local HTTP_CODE RESP_BODY
  if [ -n "${EXISTING_NOTE_ID}" ] && [ "${EXISTING_NOTE_ID}" != "null" ]; then
    echo ">> Updating existing MR note #${EXISTING_NOTE_ID} ..."
    RESP_BODY=$(curl -sS -w "\n%{http_code}" -X PUT "${NOTES_URL}/${EXISTING_NOTE_ID}" \
      -H "PRIVATE-TOKEN: ${GITLAB_TOKEN}" \
      -H "Content-Type: application/json" \
      -d "$(jq -n --arg body "${BODY}" '{body: $body}')")
    HTTP_CODE=$(tail -n1 <<< "${RESP_BODY}")
    if [ "${HTTP_CODE}" != "200" ] && [ "${HTTP_CODE}" != "201" ]; then
      echo ">> Warning: Failed to update MR note (HTTP ${HTTP_CODE}):" >&2
      sed '$d' <<< "${RESP_BODY}" >&2
    fi
  else
    echo ">> Creating new MR note ..."
    RESP_BODY=$(curl -sS -w "\n%{http_code}" -X POST "${NOTES_URL}" \
      -H "PRIVATE-TOKEN: ${GITLAB_TOKEN}" \
      -H "Content-Type: application/json" \
      -d "$(jq -n --arg body "${BODY}" '{body: $body}')")
    HTTP_CODE=$(tail -n1 <<< "${RESP_BODY}")
    if [ "${HTTP_CODE}" != "200" ] && [ "${HTTP_CODE}" != "201" ]; then
      echo ">> Warning: Failed to create MR note (HTTP ${HTTP_CODE}):" >&2
      sed '$d' <<< "${RESP_BODY}" >&2
    fi
  fi
}
