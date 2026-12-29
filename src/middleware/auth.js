const supabase = require('../config/supabase')
async function requireLogin(req, res, next) { const token = (req.headers.authorization || '').replace(/^Bearer\s+/i, ''); if (!token) return res.status(401).json({ error: 'Please log in first.' }); const { data, error } = await supabase.auth.getUser(token); if (error || !data.user) return res.status(401).json({ error: 'Your login is not valid.' }); req.loggedInUser = data.user; next() }
module.exports = { requireLogin }
