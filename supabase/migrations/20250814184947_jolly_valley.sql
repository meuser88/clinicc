/*
  # Default Data for Clinic Token & Queue Management System

  1. Default Departments
    - General Medicine
    - Cardiology  
    - Orthopedics
    - Pediatrics

  2. Default Clinic Settings
    - Maintenance mode settings
    - Payment configuration
    - Queue management settings

  3. Sample Doctor Data
    - One doctor per department for testing
*/

-- Insert default departments
INSERT INTO departments (name, display_name, description, consultation_fee, average_consultation_time, color_code) VALUES
('general', 'General Medicine', 'General medical consultation and primary care', 500.00, 15, '#3B82F6'),
('cardiology', 'Cardiology', 'Heart and cardiovascular system specialist', 800.00, 20, '#EF4444'),
('orthopedics', 'Orthopedics', 'Bone, joint, and muscle specialist', 700.00, 18, '#10B981'),
('pediatrics', 'Pediatrics', 'Child healthcare and development', 600.00, 12, '#F59E0B')
ON CONFLICT (name) DO NOTHING;

-- Insert default clinic settings
INSERT INTO clinic_settings (setting_key, setting_value, setting_type, description) VALUES
('maintenance_mode', 'false', 'general', 'Enable/disable maintenance mode'),
('maintenance_message', '"System maintenance in progress. Please try again later."', 'general', 'Message to display during maintenance'),
('enable_online_payments', 'true', 'payment', 'Enable online payment processing'),
('auto_refresh_interval', '15', 'queue', 'Auto refresh interval in seconds for queue display'),
('clinic_name', '"HealthCare Clinic"', 'general', 'Name of the clinic'),
('clinic_address', '"123 Medical Street, Healthcare City"', 'general', 'Clinic address'),
('clinic_phone', '"+1-234-567-8900"', 'general', 'Clinic contact phone'),
('working_hours', '{"start": "09:00", "end": "17:00"}', 'general', 'Clinic working hours'),
('max_tokens_per_day', '200', 'queue', 'Maximum tokens that can be issued per day'),
('token_validity_hours', '24', 'queue', 'Token validity in hours')
ON CONFLICT (setting_key) DO NOTHING;

-- Insert sample doctors
INSERT INTO doctors (name, specialization, qualification, experience_years, consultation_fee, status) VALUES
('Dr. Sarah Johnson', 'general', 'MBBS, MD Internal Medicine', 8, 500.00, 'active'),
('Dr. Michael Chen', 'cardiology', 'MBBS, MD Cardiology, DM', 12, 800.00, 'active'),
('Dr. Emily Rodriguez', 'orthopedics', 'MBBS, MS Orthopedics', 10, 700.00, 'active'),
('Dr. David Kim', 'pediatrics', 'MBBS, MD Pediatrics', 6, 600.00, 'active')
ON CONFLICT DO NOTHING;