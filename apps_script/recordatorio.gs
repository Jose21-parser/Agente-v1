/**
 * Recordatorio 20 minutos antes · Agente Agenda (Parser) · v1.0
 * Sin IA, costo 0. Corre en la cuenta de Google de José.
 *
 * Instalación (una vez):
 * 1. script.google.com > Nuevo proyecto > pega este archivo.
 * 2. Servicios (+) > Google Calendar API (Advanced service "Calendar").
 * 3. Ejecuta instalar() y acepta permisos. Crea un disparador cada 5 minutos.
 */
const ETIQUETA = '[PARSER-AGENDA]';
const BITACORA_ID = '1PJy2ATCuQfvbkSYwkzWZ2Ac9zrkohth5YcZUdkJkP9M';
const VENTANA_MIN = [18, 25]; // envía si el evento empieza entre 18 y 25 min desde ahora
const FIRMA = 'José Álvaro López Fino\nCPFR | Parser';

function instalar() {
  ScriptApp.getProjectTriggers().forEach(t => ScriptApp.deleteTrigger(t));
  ScriptApp.newTrigger('enviarRecordatorios').timeBased().everyMinutes(5).create();
}

function enviarRecordatorios() {
  const ahora = new Date();
  const desde = new Date(ahora.getTime() + VENTANA_MIN[0] * 60000);
  const hasta = new Date(ahora.getTime() + VENTANA_MIN[1] * 60000);
  const resp = Calendar.Events.list('primary', {
    timeMin: desde.toISOString(), timeMax: hasta.toISOString(),
    singleEvents: true, q: ETIQUETA, maxResults: 20
  });
  const yo = Session.getActiveUser().getEmail().toLowerCase();
  (resp.items || []).forEach(ev => {
    if (!ev.summary || ev.summary.indexOf(ETIQUETA) === -1) return;
    const priv = (ev.extendedProperties && ev.extendedProperties.private) || {};
    if (priv.recordatorio_enviado === 'si') return;
    if (ev.status === 'cancelled') return;
    const meet = ev.hangoutLink || '';
    const zona = ev.start.timeZone || 'America/Bogota';
    const hora = Utilities.formatDate(new Date(ev.start.dateTime), zona, 'HH:mm');
    const invitados = (ev.attendees || []).filter(a =>
      a.email && a.email.toLowerCase() !== yo && a.responseStatus !== 'declined' && !a.resource);
    invitados.forEach(a => {
      const en = /idioma:\s*en/i.test(ev.description || '');
      const nombre = a.displayName || a.email.split('@')[0];
      const asunto = en ? 'Reminder: our meeting starts in 20 minutes'
                        : 'Recordatorio: nuestra reunión en 20 minutos';
      const cuerpo = en
        ? `Hi ${nombre}, just a reminder that we meet in 20 minutes (${hora}, ${zona}).\nGoogle Meet link: ${meet}\nSee you shortly!\n\n${FIRMA}`
        : `Hola ${nombre}, te recuerdo que en 20 minutos nos vemos (${hora}, ${zona}).\nEnlace de Google Meet: ${meet}\n¡Hasta ahora!\n\n${FIRMA}`;
      GmailApp.sendEmail(a.email, asunto, cuerpo);
    });
    Calendar.Events.patch({extendedProperties: {private: Object.assign(priv, {recordatorio_enviado: 'si'})}},
                          'primary', ev.id);
    registrar_(ev, invitados.length);
  });
}

function registrar_(ev, n) {
  const hoja = SpreadsheetApp.openById(BITACORA_ID).getSheetByName('Acciones');
  const fecha = Utilities.formatDate(new Date(), 'America/Bogota', 'yyyy-MM-dd HH:mm');
  hoja.appendRow(['GS-' + fecha.replace(/[^0-9]/g, ''), fecha, 'recordatorio', '', '', ev.summary,
                  ev.start.dateTime, ev.start.timeZone || '', '', '', ev.id,
                  n > 0 ? 'hecho' : 'sin_invitados', `Enviado a ${n} invitado(s)`, '', 'script']);
}
