#!/usr/bin/env bash
# fleet-command.sh — Run a command across a fleet with proper error handling

HOSTS_FILE="${1:?Usage: $0 hosts-file command}"
shift
COMMAND="$*"

SUCCESS_LOG="/tmp/fleet-success.log"
FAILURE_LOG="/tmp/fleet-failure.log"
> "${SUCCESS_LOG}"
> "${FAILURE_LOG}"

while IFS= read -r host; do
    [[ -z "${host}" || "${host}" =~ ^# ]] && continue
    
    if output=$(ssh -o ConnectTimeout=5 -o BatchMode=yes "deploy@${host}" "${COMMAND}" 2>&1); then
        echo "${host}: ${output}" >> "${SUCCESS_LOG}"
    else
        echo "${host}: ${output}" >> "${FAILURE_LOG}"
    fi
done < "${HOSTS_FILE}"

total=$(wc -l < "${HOSTS_FILE}")
success=$(wc -l < "${SUCCESS_LOG}")
failed=$(wc -l < "${FAILURE_LOG}")

echo "Results: ${success}/${total} succeeded, ${failed} failed"
[[ -s "${FAILURE_LOG}" ]] && echo "Failures:" && cat "${FAILURE_LOG}"
