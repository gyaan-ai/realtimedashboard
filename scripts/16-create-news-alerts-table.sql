-- Create table for manual news alerts
CREATE TABLE IF NOT EXISTS news_alerts (
  id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
  alert_text TEXT NOT NULL,
  alert_type TEXT DEFAULT 'manual' CHECK (alert_type IN ('manual', 'win', 'upcoming')),
  wrestler_name TEXT,
  weight_class TEXT,
  created_at TIMESTAMPTZ DEFAULT NOW(),
  created_by TEXT DEFAULT 'admin'
);

-- Create index for faster queries
CREATE INDEX IF NOT EXISTS idx_news_alerts_created ON news_alerts(created_at DESC);
CREATE INDEX IF NOT EXISTS idx_news_alerts_type ON news_alerts(alert_type);

-- Enable Row Level Security
ALTER TABLE news_alerts ENABLE ROW LEVEL SECURITY;

-- Public read access
CREATE POLICY "Allow public read access on news_alerts" ON news_alerts FOR SELECT USING (true);

-- Admin insert access (you can add auth later)
CREATE POLICY "Allow insert on news_alerts" ON news_alerts FOR INSERT WITH CHECK (true);

-- Show summary
SELECT 'News alerts table created successfully' as status;
