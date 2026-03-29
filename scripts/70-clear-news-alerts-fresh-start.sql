-- Clear all manual news alerts for a fresh start
DELETE FROM news_alerts WHERE alert_type = 'manual';

-- Verify the table is empty
SELECT COUNT(*) as remaining_alerts FROM news_alerts;
