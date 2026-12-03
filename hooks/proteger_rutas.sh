#!/usr/bin/env bash
# Hook PreToolUse para Read, Edit, Write y Bash: bloquea secretos y datos personales en claro.
set -euo pipefail
input="$(cat)"
objetivo="$(jq -r '.tool_input.file_path // .tool_input.command // ""' <<<"$input")"
if grep -Eqi '(\.env($|[^a-z])|secrets/|data/raw/|data/personal/|id_rsa|credentials\.json|\.pem)' <<<"$objetivo"; then
  jq -n '{hookSpecificOutput:{hookEventName:"PreToolUse",permissionDecision:"deny",permissionDecisionReason:"Ruta protegida (secretos o datos personales)."}}'
fi
exit 0
