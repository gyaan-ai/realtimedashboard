-- Clear all news alerts to start fresh
DELETE FROM news_alerts;

-- Reset the sequence if needed
-- (Supabase will auto-generate new UUIDs for future alerts)
