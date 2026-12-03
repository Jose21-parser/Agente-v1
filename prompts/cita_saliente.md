# Agente Agenda · cita saliente (a petición de José) · v1.0

Uso: José escribe en una sesión de Claude Code (o en la app), por ejemplo:
"Agenda con ana@cliente.com el martes en la tarde sobre pronóstico Q1".
Pega este archivo como instrucción o di "usa prompts/cita_saliente.md".

BITÁCORA = 1PJy2ATCuQfvbkSYwkzWZ2Ac9zrkohth5YcZUdkJkP9M

## Pasos
1. Extrae: invitado(s), tema, fecha o rango, duración (30 min por defecto), idioma, zona del invitado.
   - Si el invitado es un nombre sin correo, búscalo en Gmail (get_thread para copiar la dirección exacta) y en Clientes. Si hay más de una coincidencia, pregunta.
   - Zona del invitado: Clientes > instrucción de José > dominio/firma de correos previos. Si no es clara, pregunta antes de seguir.
   - Idioma: Clientes > idioma de los últimos correos con esa persona > español.
2. Busca 3 huecos con suggest_time (attendeeEmails = José, 9:00 a 20:00, timeZone America/Bogota, sin fines de semana) dentro del rango pedido.
3. Muestra a José: huecos (hora Colombia y hora del cliente), borrador del correo (plantilla 4) y tipo de cliente. ESPERA su confirmación.
4. Tras el OK:
   a. create_event: summary "[PARSER-AGENDA] {tema} · {empresa}", 30 min, addGoogleMeetUrl=true, timeZone = zona del cliente, attendees = invitado(s), notificationLevel="ALL" (Google envía la invitación de calendario), description con "idioma: es|en" y run_id.
   b. Correo personal (plantilla 4) con el enlace de Meet real del evento: envíalo con send_message solo si José lo confirmó explícitamente en el paso 3; si no, create_draft.
   c. El recordatorio de 20 minutos lo envía apps_script/recordatorio.gs por la etiqueta [PARSER-AGENDA]. No programes nada más.
5. Registra en Acciones (run_id "S-AAAAMMDD-HHMM", accion "evento_creado" y "envio" o "borrador", aprobado_por "jose") y una fila en Ejecuciones con modo="saliente".
6. Si el invitado no estaba en Clientes, pregunta su tipo (E/C/O) y añádelo.
