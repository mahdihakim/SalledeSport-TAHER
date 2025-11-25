-- ============================================
-- CHANGE ADMIN PASSWORD
-- ============================================
-- This script updates an admin user's password to "Admin123"
-- Run this in Supabase SQL Editor

-- Update admin password (replace 'admin@gym.com' with your admin email)
UPDATE auth.users
SET 
    encrypted_password = crypt('Admin123', gen_salt('bf')),
    updated_at = NOW()
WHERE email = 'admin@gym.com';

-- Verify the update
SELECT 
    id,
    email,
    role,
    created_at,
    updated_at
FROM auth.users
WHERE email = 'admin@gym.com';

-- Alternative: Update password for all admin users
-- Uncomment the following if you want to update ALL admins at once

/*
UPDATE auth.users
SET 
    encrypted_password = crypt('Admin123', gen_salt('bf')),
    updated_at = NOW()
WHERE id IN (
    SELECT id FROM profiles WHERE role = 'ADMIN'
);
*/

-- To change password for a specific admin by email:
-- Just replace 'admin@gym.com' with the actual admin email address

-- Note: After running this script, the admin can login with:
-- Email: admin@gym.com (or whatever email you specified)
-- Password: Admin123
