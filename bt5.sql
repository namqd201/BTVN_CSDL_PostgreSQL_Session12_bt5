-- 1. Tạo bảng employees
CREATE TABLE employees (
    emp_id SERIAL PRIMARY KEY,
    name VARCHAR(50),
    position VARCHAR(50)
);

-- 2. Tạo bảng employee_log
CREATE TABLE employee_log (
    log_id SERIAL PRIMARY KEY,
    emp_name VARCHAR(50),
    action_time TIMESTAMP
);

-- 3. Viết Hàm Trigger
CREATE OR REPLACE FUNCTION log_employee_update()
RETURNS TRIGGER 
LANGUAGE plpgsql
AS $$
BEGIN
    -- Kiểm tra nếu tên hoặc chức vụ có thay đổi
    IF OLD.name IS DISTINCT FROM NEW.name OR OLD.position IS DISTINCT FROM NEW.position THEN
        INSERT INTO employee_log (emp_name, action_time)
        VALUES (NEW.name || ' (Cập nhật)', NOW());
    END IF;
    RETURN NEW; 
END;
$$;

-- 4. Tạo Trigger AFTER UPDATE
CREATE TRIGGER employee_update_trigger
AFTER UPDATE ON employees
FOR EACH ROW
EXECUTE FUNCTION log_employee_update();

-- 5. Thực hiện UPDATE và kiểm tra
INSERT INTO employees (name, position) VALUES ('Tran Van P', 'Junior Dev');
SELECT * FROM employees;

-- Thay đổi chức vụ
UPDATE employees SET position = 'Senior Dev' WHERE name = 'Tran Van P'; 

SELECT * FROM employee_log;


