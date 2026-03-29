-- Create breaking_news table for urgent announcements

CREATE TABLE IF NOT EXISTS breaking_news (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    message TEXT NOT NULL,
    severity TEXT DEFAULT 'critical' CHECK (severity IN ('info', 'warning', 'critical')),
    is_active BOOLEAN DEFAULT true,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    published_at TIMESTAMPTZ DEFAULT NOW()
);

-- Create index for active breaking news
CREATE INDEX IF NOT EXISTS idx_breaking_news_active ON breaking_news(is_active, published_at DESC);

-- Insert a test breaking news (you can delete this after testing)
-- INSERT INTO breaking_news (message, severity) VALUES ('Test Breaking News: NC United wrestler advances to finals!', 'critical');
