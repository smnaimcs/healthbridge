-- db/migration/V1__Initial_schema.sql
CREATE TABLE users (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    email VARCHAR(255) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    role VARCHAR(20) NOT NULL CHECK (role IN ('PATIENT', 'DOCTOR', 'ADMIN')),
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    date_of_birth DATE,
    address TEXT,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    last_login_at TIMESTAMP
);

CREATE TABLE user_profiles (
    id UUID PRIMARY KEY REFERENCES users(id),
    profile_picture_url VARCHAR(500),
    bio TEXT,
    specialization VARCHAR(100), -- For doctors
    license_number VARCHAR(100), -- For doctors
    consultation_fee DECIMAL(10,2), -- For doctors
    emergency_contact_name VARCHAR(100), -- For patients
    emergency_contact_phone VARCHAR(20), -- For patients
    insurance_provider VARCHAR(100), -- For patients
    insurance_id VARCHAR(100) -- For patients
);

CREATE TABLE audit_logs (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID REFERENCES users(id),
    action VARCHAR(100) NOT NULL,
    resource_type VARCHAR(100) NOT NULL,
    resource_id UUID,
    old_values JSONB,
    new_values JSONB,
    ip_address INET,
    user_agent TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Create indexes
CREATE INDEX idx_users_email ON users(email);
CREATE INDEX idx_users_role ON users(role);
CREATE INDEX idx_audit_logs_user_id ON audit_logs(user_id);
CREATE INDEX idx_audit_logs_created_at ON audit_logs(created_at);

-- Insert default admin user (password will be hashed in application)
INSERT INTO users (id, email, password_hash, role, first_name, last_name) 
VALUES (
    'a0eebc99-9c0b-4ef8-bb6d-6bb9bd380a11', 
    'admin@healthbridge.com', 
    '$2a$10$placeholder_hashed_password', 
    'ADMIN', 
    'System', 
    'Administrator'
);
