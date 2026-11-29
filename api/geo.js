// Geolocalización aproximada proporcionada por la red de Vercel.
// No devuelve ni almacena la IP del visitante.
function decode(value){
  if(!value) return '';
  try{ return decodeURIComponent(value); }catch(e){ return String(value); }
}

module.exports = function handler(req, res){
  res.setHeader('Cache-Control', 'private, max-age=60');
  res.setHeader('Content-Type', 'application/json; charset=utf-8');

  var h = req.headers || {};
  var latitude = parseFloat(h['x-vercel-ip-latitude']);
  var longitude = parseFloat(h['x-vercel-ip-longitude']);

  res.status(200).json({
    source: 'vercel',
    continent: h['x-vercel-ip-continent'] || '',
    country: h['x-vercel-ip-country'] || '',
    region: h['x-vercel-ip-country-region'] || '',
    city: decode(h['x-vercel-ip-city']),
    postalCode: h['x-vercel-ip-postal-code'] || '',
    timezone: h['x-vercel-ip-timezone'] || '',
    latitude: isFinite(latitude) ? latitude : null,
    longitude: isFinite(longitude) ? longitude : null
  });
};
