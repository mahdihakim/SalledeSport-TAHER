-- ============================================
-- MISSING TABLES FOR FLUTTER APP
-- ============================================
-- Run this script after running supabase_setup.sql
-- These tables are referenced in the Flutter controllers

-- User Activities (daily workout logs)
CREATE TABLE IF NOT EXISTS user_activities (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    sport_id UUID REFERENCES sports(id) ON DELETE SET NULL,
    activity_date TIMESTAMPTZ NOT NULL DEFAULT NOW(),
    duration_minutes INTEGER NOT NULL,
    calories_burned DECIMAL(10,2),
    notes TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_user_activities_user_date ON user_activities(user_id, activity_date);

-- Trigger for updated_at
CREATE TRIGGER update_user_activities_updated_at
    BEFORE UPDATE ON user_activities
    FOR EACH ROW
    EXECUTE FUNCTION update_updated_at_column();

-- Daily Progress (steps, water, weight tracking)
CREATE TABLE IF NOT EXISTS daily_progress (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES auth.users(id) ON DELETE CASCADE,
    date DATE NOT NULL,
    steps INTEGER DEFAULT 0,
    water_liters DECIMAL(5,2) DEFAULT 0,
    weight DECIMAL(5,2),
    notes TEXT,
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW(),
    UNIQUE(user_id, date)
);

CREATE INDEX IF NOT EXISTS idx_daily_progress_user_date ON daily_progress(user_id, date);

-- Trigger for updated_at
CREATE TRIGGER update_daily_progress_updated_at
    BEFORE UPDATE ON daily_progress
    FOR EACH ROW
    EXECUTE FUNCTION update_updated_at_column();

-- Training Sessions (trainer-client appointments)
CREATE TABLE IF NOT EXISTS training_sessions (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    trainer_id UUID NOT NULL REFERENCES trainers(id) ON DELETE CASCADE,
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE,
    session_time TIMESTAMPTZ NOT NULL,
    duration_minutes INTEGER DEFAULT 60,
    session_type VARCHAR(100),
    notes TEXT,
    status VARCHAR(20) DEFAULT 'scheduled', -- scheduled, completed, cancelled
    created_at TIMESTAMPTZ DEFAULT NOW(),
    updated_at TIMESTAMPTZ DEFAULT NOW()
);

CREATE INDEX IF NOT EXISTS idx_training_sessions_trainer ON training_sessions(trainer_id, session_time);
CREATE INDEX IF NOT EXISTS idx_training_sessions_user ON training_sessions(user_id, session_time);

-- Trigger for updated_at
CREATE TRIGGER update_training_sessions_updated_at
    BEFORE UPDATE ON training_sessions
    FOR EACH ROW
    EXECUTE FUNCTION update_updated_at_column();

-- ============================================
-- ROW LEVEL SECURITY (RLS) POLICIES
-- ============================================

-- Enable RLS
ALTER TABLE user_activities ENABLE ROW LEVEL SECURITY;
ALTER TABLE daily_progress ENABLE ROW LEVEL SECURITY;
ALTER TABLE training_sessions ENABLE ROW LEVEL SECURITY;

-- User Activities Policies
CREATE POLICY "Users can view their own activities"
    ON user_activities FOR SELECT
    USING (auth.uid() = user_id);

CREATE POLICY "Users can insert their own activities"
    ON user_activities FOR INSERT
    WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update their own activities"
    ON user_activities FOR UPDATE
    USING (auth.uid() = user_id);

CREATE POLICY "Users can delete their own activities"
    ON user_activities FOR DELETE
    USING (auth.uid() = user_id);

-- Trainers can view their clients' activities
CREATE POLICY "Trainers can view client activities"
    ON user_activities FOR SELECT
    USING (
        EXISTS (
            SELECT 1 FROM users u
            WHERE u.id = user_activities.user_id
            AND u.trainer_id = auth.uid()
        )
    );

-- Daily Progress Policies
CREATE POLICY "Users can view their own progress"
    ON daily_progress FOR SELECT
    USING (auth.uid() = user_id);

CREATE POLICY "Users can insert their own progress"
    ON daily_progress FOR INSERT
    WITH CHECK (auth.uid() = user_id);

CREATE POLICY "Users can update their own progress"
    ON daily_progress FOR UPDATE
    USING (auth.uid() = user_id);

-- Trainers can view their clients' progress
CREATE POLICY "Trainers can view client progress"
    ON daily_progress FOR SELECT
    USING (
        EXISTS (
            SELECT 1 FROM users u
            WHERE u.id = daily_progress.user_id
            AND u.trainer_id = auth.uid()
        )
    );

-- Training Sessions Policies
CREATE POLICY "Trainers can view their sessions"
    ON training_sessions FOR SELECT
    USING (auth.uid() = trainer_id);

CREATE POLICY "Users can view their sessions"
    ON training_sessions FOR SELECT
    USING (auth.uid() = user_id);

CREATE POLICY "Trainers can create sessions"
    ON training_sessions FOR INSERT
    WITH CHECK (auth.uid() = trainer_id);

CREATE POLICY "Trainers can update their sessions"
    ON training_sessions FOR UPDATE
    USING (auth.uid() = trainer_id);

CREATE POLICY "Trainers can delete their sessions"
    ON training_sessions FOR DELETE
    USING (auth.uid() = trainer_id);

-- Admins have full access to all tables
CREATE POLICY "Admins have full access to user_activities"
    ON user_activities FOR ALL
    USING (
        EXISTS (
            SELECT 1 FROM profiles
            WHERE profiles.id = auth.uid()
            AND profiles.role = 'ADMIN'
        )
    );

CREATE POLICY "Admins have full access to daily_progress"
    ON daily_progress FOR ALL
    USING (
        EXISTS (
            SELECT 1 FROM profiles
            WHERE profiles.id = auth.uid()
            AND profiles.role = 'ADMIN'
        )
    );

CREATE POLICY "Admins have full access to training_sessions"
    ON training_sessions FOR ALL
    USING (
        EXISTS (
            SELECT 1 FROM profiles
            WHERE profiles.id = auth.uid()
            AND profiles.role = 'ADMIN'
        )
    );

-- ============================================
-- SAMPLE DATA (Optional)
-- ============================================

-- Insert sample user activity (replace with real user IDs after user registration)
-- INSERT INTO user_activities (user_id, sport_id, activity_date, duration_minutes, calories_burned, notes)
-- VALUES 
-- (
--     (SELECT id FROM auth.users LIMIT 1),
--     (SELECT id FROM sports WHERE name = 'Running' LIMIT 1),
--     NOW(),
--     30,
--     300,
--     'Morning run'
-- );

-- Insert sample daily progress
-- INSERT INTO daily_progress (user_id, date, steps, water_liters, weight)
-- VALUES
-- (
--     (SELECT id FROM auth.users LIMIT 1),
--     CURRENT_DATE,
--     8000,
--     2.5,
--     75.5
-- );

COMMENT ON TABLE user_activities IS 'Tracks daily workout activities and exercise logs for members';
COMMENT ON TABLE daily_progress IS 'Tracks daily metrics like steps, water intake, and weight for members';
COMMENT ON TABLE training_sessions IS 'Manages scheduled training sessions between trainers and clients';
