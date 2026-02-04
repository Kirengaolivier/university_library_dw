CREATE INDEX idx_time ON library_usage_fact(time_key);
CREATE INDEX idx_student ON library_usage_fact(student_key);
CREATE INDEX idx_department ON library_usage_fact(department_key);
CREATE INDEX idx_resource ON library_usage_fact(resource_key);
CREATE INDEX idx_room ON library_usage_fact(room_key);