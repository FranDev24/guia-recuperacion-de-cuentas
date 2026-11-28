// Configuración pública leída por el cliente. No contiene secretos.
// El ID de medición de GA4 es público; se inyecta desde variables de entorno de Vercel.
module.exports = function handler(req, res) {
  res.setHeader('Cache-Control', 'public, max-age=300');
  res.setHeader('Content-Type', 'application/json; charset=utf-8');
  res.status(200).json({
    gaMeasurementId: process.env.VITE_GA_MEASUREMENT_ID || process.env.GA_MEASUREMENT_ID || ''
  });
};
