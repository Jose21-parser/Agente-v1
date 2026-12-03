#!/usr/bin/env bash
# Prueba el hook de envío. Uso: AGENDA_OWNER_EMAIL=tu@correo bash pruebas/probar_hooks.sh
set -u; cd "$(dirname "$0")/.."; fallos=0
t(){ r=$(echo "$2" | bash hooks/validar_envio.sh | jq -r '.hookSpecificOutput.permissionDecision // "allow"'); r=${r:-allow}; [[ "$r" == "$3" ]] && echo "OK   $1" || { echo "FALLA $1 ($r)"; fallos=$((fallos+1)); }; }
O="$AGENDA_OWNER_EMAIL"
t "envío a José"      "{\"tool_name\":\"mcp__Gmail__send_message\",\"tool_input\":{\"to\":[\"$O\"]}}" allow
t "envío a tercero"   '{"tool_name":"mcp__Gmail__send_message","tool_input":{"to":["x@demo.com"]}}' deny
t "bcc oculto"        "{\"tool_name\":\"mcp__Gmail__send_message\",\"tool_input\":{\"to\":[\"$O\"],\"bcc\":[\"x@demo.com\"]}}" deny
t "borrador por id"   '{"tool_name":"mcp__Gmail__send_message","tool_input":{"draftId":"d1"}}' deny
t "reply normal"      '{"tool_name":"mcp__Gmail__reply","tool_input":{"messageId":"m1"}}' allow
t "reply con cc"      '{"tool_name":"mcp__Gmail__reply","tool_input":{"messageId":"m1","cc":["x@demo.com"]}}' deny
t "reply a todos"     '{"tool_name":"mcp__Gmail__reply","tool_input":{"messageId":"m1","replyAll":true}}' deny
t "reenvío"           '{"tool_name":"mcp__Gmail__forward","tool_input":{}}' deny
echo "Fallos: $fallos"; exit $fallos
