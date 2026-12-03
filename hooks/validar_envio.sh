#!/usr/bin/env bash
# Hook PreToolUse: controla todo envío de correo del agente.
# Permite: send_message solo a AGENDA_OWNER_EMAIL; reply sin cambiar destinatarios ni replyAll.
# Bloquea: cualquier otro destinatario, reenvíos y envío de borradores por id.
set -euo pipefail
OWNER="${AGENDA_OWNER_EMAIL:-}"
input="$(cat)"
tool="$(jq -r '.tool_name // ""' <<<"$input")"

deny() {
  jq -n --arg r "$1" '{hookSpecificOutput:{hookEventName:"PreToolUse",permissionDecision:"deny",permissionDecisionReason:$r}}'
  exit 0
}

case "$tool" in
  mcp__Gmail__send_message)
    [[ -z "$OWNER" ]] && deny "AGENDA_OWNER_EMAIL no configurado: crea un borrador."
    draft="$(jq -r '.tool_input.draftId // ""' <<<"$input")"
    [[ -n "$draft" ]] && deny "Enviar borradores por id no está permitido: José los envía."
    otros="$(jq -r --arg o "$OWNER" '[(.tool_input.to // []), (.tool_input.cc // []), (.tool_input.bcc // [])] | add | map(ascii_downcase) | map(select(. != ($o|ascii_downcase))) | length' <<<"$input")"
    [[ "$otros" != "0" ]] && deny "send_message solo puede ir a José. Para clientes usa reply (calientes) o create_draft."
    ;;
  mcp__Gmail__reply)
    over="$(jq -r '[(.tool_input.to // []), (.tool_input.cc // []), (.tool_input.bcc // [])] | add | length' <<<"$input")"
    all="$(jq -r '.tool_input.replyAll // false' <<<"$input")"
    [[ "$over" != "0" || "$all" == "true" ]] && deny "reply no puede cambiar destinatarios ni responder a todos."
    ;;
  mcp__Gmail__forward)
    deny "Reenviar correos está prohibido para el agente."
    ;;
esac
exit 0
