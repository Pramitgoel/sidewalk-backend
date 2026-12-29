const { createClient } = require('@supabase/supabase-js')
module.exports = createClient(process.env.SUPABASE_URL || 'https://placeholder.supabase.co', process.env.SUPABASE_SERVICE_ROLE_KEY || 'placeholder-service-role-key')
