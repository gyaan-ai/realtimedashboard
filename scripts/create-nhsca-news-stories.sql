-- Create NHSCA News Stories table
CREATE TABLE IF NOT EXISTS nhsca_news_stories (
  id UUID DEFAULT gen_random_uuid() PRIMARY KEY,
  title TEXT NOT NULL,
  content TEXT NOT NULL,
  story_type TEXT NOT NULL DEFAULT 'update', -- 'update', 'recap', 'preview', 'alert'
  classification TEXT, -- NULL for all divisions, or 'Freshman', 'Sophomore', 'Junior', 'Senior'
  featured_wrestlers TEXT[], -- Array of wrestler names featured
  is_published BOOLEAN DEFAULT true,
  publish_date TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  created_at TIMESTAMP WITH TIME ZONE DEFAULT NOW(),
  updated_at TIMESTAMP WITH TIME ZONE DEFAULT NOW()
);

-- Index for fast queries
CREATE INDEX IF NOT EXISTS idx_nhsca_news_published ON nhsca_news_stories(is_published, publish_date DESC);
CREATE INDEX IF NOT EXISTS idx_nhsca_news_type ON nhsca_news_stories(story_type);
