-- Migration: Add project members table and password protection
-- Date: 2024-12-02
-- Description: 
--   1. Creates project_members table for team assignment
--   2. Adds gallery password protection columns to projects

-- ============================================
-- PART 1: Project Members Table
-- ============================================

CREATE TABLE IF NOT EXISTS project_members (
    id SERIAL PRIMARY KEY,
    project_id INTEGER NOT NULL,
    user_id VARCHAR(36) NOT NULL,
    role VARCHAR(20) DEFAULT 'editor',  -- 'owner', 'editor', 'viewer'
    assigned_at TIMESTAMP DEFAULT NOW(),
    assigned_by VARCHAR(36),
    CONSTRAINT fk_project_members_project FOREIGN KEY (project_id) REFERENCES projects(id) ON DELETE CASCADE,
    CONSTRAINT fk_project_members_user FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    CONSTRAINT fk_project_members_assigned_by FOREIGN KEY (assigned_by) REFERENCES users(id) ON DELETE SET NULL,
    CONSTRAINT uq_project_member UNIQUE (project_id, user_id)
);

-- Indexes for efficient queries
CREATE INDEX IF NOT EXISTS idx_project_members_user ON project_members(user_id);
CREATE INDEX IF NOT EXISTS idx_project_members_project ON project_members(project_id);
CREATE INDEX IF NOT EXISTS idx_project_members_role ON project_members(role);

-- ============================================
-- PART 2: Password Protection for Galleries
-- ============================================

-- Add password protection columns to projects table
ALTER TABLE projects ADD COLUMN IF NOT EXISTS is_password_protected BOOLEAN DEFAULT FALSE;
ALTER TABLE projects ADD COLUMN IF NOT EXISTS gallery_password VARCHAR(255) NULL;

-- Index for quick lookup of protected galleries
CREATE INDEX IF NOT EXISTS idx_projects_password_protected ON projects(is_password_protected) WHERE is_password_protected = TRUE;

-- ============================================
-- PART 3: Auto-assign existing projects to studio owners
-- ============================================

-- Insert project owner records for all existing projects
-- The studio owner becomes the project owner
INSERT INTO project_members (project_id, user_id, role, assigned_at)
SELECT 
    p.id as project_id,
    u.id as user_id,
    'owner' as role,
    NOW() as assigned_at
FROM projects p
JOIN users u ON u.studio_id = p.studio_id AND u.role = 'studio_owner'
WHERE NOT EXISTS (
    SELECT 1 FROM project_members pm 
    WHERE pm.project_id = p.id AND pm.user_id = u.id
);

-- ============================================
-- Rollback commands (for reference):
-- DROP TABLE IF EXISTS project_members;
-- ALTER TABLE projects DROP COLUMN IF EXISTS is_password_protected;
-- ALTER TABLE projects DROP COLUMN IF EXISTS gallery_password;
-- ============================================
