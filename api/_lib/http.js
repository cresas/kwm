const SENSITIVE = ['sheets_config', 'sheets_state'];

export function cors(res) {
  res.setHeader('Access-Control-Allow-Origin', '*');
  res.setHeader('Access-Control-Allow-Methods', 'GET, POST, PUT, DELETE, OPTIONS');
  res.setHeader('Access-Control-Allow-Headers', 'Content-Type, Authorization');
  res.setHeader('Cache-Control', 'no-store');
}

export function ok(res, data, status = 200) {
  return res.status(status).json(data);
}

export function fail(res, message, status = 500) {
  return res.status(status).json({ error: message });
}

export function isSensitiveKey(key) {
  return SENSITIVE.includes(String(key));
}
