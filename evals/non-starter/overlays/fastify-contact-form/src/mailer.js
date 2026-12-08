// Mailer finto finché non si sceglie il servizio: tiene le mail in memoria e le scrive nel log.
export const createMailer = ({ log = console } = {}) => {
  const sent = [];
  return {
    sent,
    send: async ({ to, subject, text }) => {
      sent.push({ to, subject, text });
      log.info?.(`mail a ${to}: ${subject}`);
    },
  };
};
