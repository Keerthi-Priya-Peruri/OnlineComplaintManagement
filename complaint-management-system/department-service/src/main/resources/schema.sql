-- Department Service Database Schema
-- Database: municipality_departments

-- Create database if not exists
CREATE DATABASE IF NOT EXISTS municipality_departments;
USE municipality_departments;

-- Departments table
CREATE TABLE IF NOT EXISTS departments (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    category VARCHAR(50) NOT NULL,
    contact_number VARCHAR(20),
    email VARCHAR(100),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    
    INDEX idx_category (category),
    INDEX idx_is_active (is_active),
    INDEX idx_name (name)
);

-- Staff table
CREATE TABLE IF NOT EXISTS staff (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone_number VARCHAR(20),
    address VARCHAR(200),
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    department_id BIGINT,
    
    FOREIGN KEY (department_id) REFERENCES departments(id) ON DELETE SET NULL,
    INDEX idx_username (username),
    INDEX idx_email (email),
    INDEX idx_department_id (department_id),
    INDEX idx_is_active (is_active)
);

-- Insert sample departments
INSERT INTO departments (name, description, category, contact_number, email) VALUES
('Water Works Department', 'Manages water supply, treatment, and distribution systems', 'WATER', '+1-555-0101', 'water@municipality.gov'),
('Sanitation Department', 'Handles waste collection, recycling, and street cleaning', 'SANITATION', '+1-555-0102', 'sanitation@municipality.gov'),
('Roads and Infrastructure', 'Maintains roads, bridges, and public infrastructure', 'ROADS', '+1-555-0103', 'roads@municipality.gov'),
('Electrical Department', 'Manages street lighting and electrical infrastructure', 'ELECTRICITY', '+1-555-0104', 'electricity@municipality.gov'),
('Waste Management', 'Handles solid waste disposal and recycling programs', 'WASTE', '+1-555-0105', 'waste@municipality.gov'),
('Public Works', 'General public works and maintenance services', 'OTHER', '+1-555-0106', 'publicworks@municipality.gov');

-- Insert sample staff members
INSERT INTO staff (username, full_name, email, phone_number, address, department_id) VALUES
('john.smith', 'John Smith', 'john.smith@municipality.gov', '+1-555-0201', '123 Main St, City', 1),
('sarah.jones', 'Sarah Jones', 'sarah.jones@municipality.gov', '+1-555-0202', '456 Oak Ave, City', 1),
('mike.brown', 'Mike Brown', 'mike.brown@municipality.gov', '+1-555-0203', '789 Pine Rd, City', 2),
('lisa.davis', 'Lisa Davis', 'lisa.davis@municipality.gov', '+1-555-0204', '321 Elm St, City', 2),
('david.wilson', 'David Wilson', 'david.wilson@municipality.gov', '+1-555-0205', '654 Maple Dr, City', 3),
('emma.garcia', 'Emma Garcia', 'emma.garcia@municipality.gov', '+1-555-0206', '987 Cedar Ln, City', 3),
('james.martinez', 'James Martinez', 'james.martinez@municipality.gov', '+1-555-0207', '147 Birch Way, City', 4),
('anna.rodriguez', 'Anna Rodriguez', 'anna.rodriguez@municipality.gov', '+1-555-0208', '258 Spruce Ct, City', 4),
('robert.lee', 'Robert Lee', 'robert.lee@municipality.gov', '+1-555-0209', '369 Willow Pl, City', 5),
('maria.taylor', 'Maria Taylor', 'maria.taylor@municipality.gov', '+1-555-0210', '741 Aspen Blvd, City', 5),
('thomas.anderson', 'Thomas Anderson', 'thomas.anderson@municipality.gov', '+1-555-0211', '852 Poplar St, City', 6),
('jennifer.white', 'Jennifer White', 'jennifer.white@municipality.gov', '+1-555-0212', '963 Sycamore Ave, City', 6);

-- Create indexes for better performance
CREATE INDEX idx_departments_created_at ON departments(created_at);
CREATE INDEX idx_staff_created_at ON staff(created_at);
CREATE INDEX idx_staff_full_name ON staff(full_name);

-- Create view for active departments with staff count
CREATE OR REPLACE VIEW active_departments_with_staff_count AS
SELECT 
    d.id,
    d.name,
    d.description,
    d.category,
    d.contact_number,
    d.email,
    d.is_active,
    d.created_at,
    d.updated_at,
    COUNT(s.id) as staff_count
FROM departments d
LEFT JOIN staff s ON d.id = s.department_id AND s.is_active = TRUE
WHERE d.is_active = TRUE
GROUP BY d.id, d.name, d.description, d.category, d.contact_number, d.email, d.is_active, d.created_at, d.updated_at;

-- Create view for staff with department information
CREATE OR REPLACE VIEW staff_with_departments AS
SELECT 
    s.id,
    s.username,
    s.full_name,
    s.email,
    s.phone_number,
    s.address,
    s.is_active,
    s.created_at,
    s.updated_at,
    d.id as department_id,
    d.name as department_name,
    d.category as department_category
FROM staff s
LEFT JOIN departments d ON s.department_id = d.id
WHERE s.is_active = TRUE;