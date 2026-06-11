CREATE DATABASE CompDB;
USE CompDB;

-- Employee Table
CREATE TABLE Employee (
    emp_id INT PRIMARY KEY,
    emp_name VARCHAR(100),
    department VARCHAR(50)
);

-- Salary Table
CREATE TABLE Salary (
    emp_id INT,
    total_salary DECIMAL(10,2),
    financial_year VARCHAR(10),
    FOREIGN KEY (emp_id) REFERENCES Employee(emp_id)
);

-- Performance Table
CREATE TABLE Performance (
    emp_id INT,
    ratings DECIMAL(3,2),
    tags VARCHAR(20),
    FOREIGN KEY (emp_id) REFERENCES Employee(emp_id)
);

-- Employee Data
INSERT INTO Employee VALUES
(101, 'Shruti', 'AI'),
(102, 'Rahul', 'HR'),
(103, 'Priya', 'Finance'),
(104, 'Amit', 'IT'),
(105, 'Neha', 'Marketing'),
(106, 'Rohan', 'AI'),
(107, 'Sneha', 'HR'),
(108, 'Karan', 'Finance'),
(109, 'Pooja', 'IT'),
(110, 'Vikas', 'Marketing'),
(111, 'Anjali', 'AI'),
(112, 'Ritesh', 'HR'),
(113, 'Meera', 'Finance'),
(114, 'Arjun', 'IT'),
(115, 'Kavya', 'Marketing');

-- Salary Data
INSERT INTO Salary VALUES
(101, 800000, '2025-26'),
(102, 500000, '2025-26'),
(103, 900000, '2025-26'),
(104, 700000, '2025-26'),
(105, 600000, '2025-26'),
(106, 850000, '2025-26'),
(107, 450000, '2025-26'),
(108, 950000, '2025-26'),
(109, 750000, '2025-26'),
(110, 550000, '2025-26'),
(111, 880000, '2025-26'),
(112, 480000, '2025-26'),
(113, 920000, '2025-26'),
(114, 680000, '2025-26'),
(115, 620000, '2025-26');

-- Performance Data
INSERT INTO Performance VALUES
(101, 4.8, 'Excellent'),
(102, 3.2, 'Bad'),
(103, 4.5, 'Good'),
(104, 4.9, 'Excellent'),
(105, 4.1, 'Good'),
(106, 2.8, 'Bad'),
(107, 4.7, 'Excellent'),
(108, 4.3, 'Good'),
(109, 3.0, 'Bad'),
(110, 4.8, 'Excellent'),
(111, 4.4, 'Good'),
(112, 2.9, 'Bad'),
(113, 4.9, 'Excellent'),
(114, 4.2, 'Good'),
(115, 3.1, 'Bad');

-- Employees with Excellent Performance
SELECT e.emp_id,
       e.emp_name,
       e.department,
       s.total_salary,
       p.ratings,
       p.tags
FROM Employee e
JOIN Salary s ON e.emp_id = s.emp_id
JOIN Performance p ON e.emp_id = p.emp_id
WHERE p.tags = 'Excellent';