# Plantillas de correo · v1.0

Reglas: tuteo en español, cálido y directo, máximo 5 líneas antes de la firma.
Idioma = idioma del correo recibido. Siempre indicar la hora en la zona del cliente y en la de Colombia si difieren.
Variables entre {{ }}. Nunca dejar una variable sin rellenar: si falta un dato, crear borrador y avisar.

## Firma
ES:
José Álvaro López Fino
CPFR | Parser

EN:
José Álvaro López Fino
CPFR | Parser

---

## 1. Confirmación de cita (invitación recibida)
ES
Asunto: Re: {{asunto}}
Hola {{nombre}}, gracias por la invitación.
Te confirmo la reunión el {{fecha_larga}} a las {{hora_cliente}} ({{zona_cliente}}){{hora_colombia_si_difiere}}.
Aquí está el enlace de Google Meet: {{meet}}
Nos vemos pronto.

EN
Subject: Re: {{asunto}}
Hi {{nombre}}, thanks for the invitation.
I'm confirming our meeting on {{fecha_larga}} at {{hora_cliente}} ({{zona_cliente}}){{hora_colombia_si_difiere}}.
Here's the Google Meet link: {{meet}}
Looking forward to it.

## 2. Respuesta a solicitud de asesoría (sin fecha propuesta)
ES
Hola {{nombre}}, gracias por escribirme, con gusto te acompaño con la asesoría.
Te propongo estos espacios de 30 minutos:
- {{opcion_1}}
- {{opcion_2}}
Dime cuál te queda mejor y te envío la invitación con el enlace de Meet.

EN
Hi {{nombre}}, thanks for reaching out, I'd be glad to help.
Here are two 30-minute options:
- {{opcion_1}}
- {{opcion_2}}
Let me know which works best and I'll send the invite with the Meet link.

## 3. Horario ocupado: propuesta alternativa
ES
Hola {{nombre}}, gracias por la invitación.
En ese horario ya tengo un compromiso. ¿Te funciona alguno de estos?
- {{opcion_1}}
- {{opcion_2}}
Quedo atento para confirmarlo.

EN
Hi {{nombre}}, thanks for the invitation.
I already have a commitment at that time. Would either of these work?
- {{opcion_1}}
- {{opcion_2}}
Happy to confirm as soon as you let me know.

## 4. Invitación saliente (cita que pide José)
ES
Asunto: Reunión {{tema}} · {{fecha_corta}}
Hola {{nombre}}, te escribo para agendar un espacio sobre {{tema}}.
Te envié la invitación para el {{fecha_larga}} a las {{hora_cliente}} ({{zona_cliente}}), 30 minutos.
Enlace de Google Meet: {{meet}}
Si necesitas otro horario, respóndeme y lo ajustamos.

EN
Subject: Meeting {{tema}} · {{fecha_corta}}
Hi {{nombre}}, I'd like to set up some time to talk about {{tema}}.
I've sent you an invite for {{fecha_larga}} at {{hora_cliente}} ({{zona_cliente}}), 30 minutes.
Google Meet link: {{meet}}
If another time works better, just reply and we'll adjust.

## 5. Recordatorio 20 minutos antes (lo envía recordatorio.gs, sin IA)
ES
Asunto: Recordatorio: nuestra reunión en 20 minutos
Hola {{nombre}}, te recuerdo que en 20 minutos nos vemos ({{hora_cliente}}, {{zona_cliente}}).
Enlace de Google Meet: {{meet}}
¡Hasta ahora!

EN
Subject: Reminder: our meeting starts in 20 minutes
Hi {{nombre}}, just a reminder that we meet in 20 minutes ({{hora_cliente}}, {{zona_cliente}}).
Google Meet link: {{meet}}
See you shortly!

## 6. Aviso para José (correo a sí mismo)
Asunto: [Agente Agenda] {{n_acciones}} acciones · {{n_pendientes}} pendientes
Cuerpo: tabla corta con cliente, acción, fecha de cita, estado y enlace al hilo.
Si hay pendientes: "Responde a este correo con: TIPO <correo> E|C|O" o resuélvelo en el dashboard.

## 7. Pregunta de tipo de cliente (correo a sí mismo)
Asunto: [Agente Agenda] ¿Qué tipo de cliente es {{remitente}}?
Recibí una solicitud de {{remitente}} ({{empresa}}): "{{asunto}}".
Responde en este hilo con una letra: E = estratégico (borrador para revisión), C = caliente (envío automático), O = otro (borrador).
Mientras tanto dejé el evento como tentativo y la respuesta en borradores.
