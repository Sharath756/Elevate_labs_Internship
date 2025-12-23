CREATE DATABASE hr_analytics;
USE hr_analytics;

CREATE TABLE departments(
dept_id INT PRIMARY KEY,
dept_name VARCHAR(50) 
);

CREATE TABLE jobs(
job_id INT PRIMARY KEY,
job_title VARCHAR(50)
);

CREATE TABLE employees (
emp_id INT PRIMARY KEY,
emp_name VARCHAR(50),
gender VARCHAR(10),
hire_date DATE,
dept_id INT,
job_id INT,
attrition VARCHAR(5),
FOREIGN KEY (dept_id) REFERENCES departments(dept_id),
FOREIGN KEY (job_id) REFERENCES jobs(job_id)
);

CREATE TABLE salaries(
emp_id INT,
salary INT,
FOREIGN KEY (emp_id) REFERENCES employees(emp_id)
);

CREATE TABLE performance_reviews(
emp_id INT,
performance_rating INT,
review_date DATE,
FOREIGN KEY (emp_id) REFERENCES employees(emp_id)
);

INSERT INTO departments VALUES
(1, 'HR'),
(2, 'IT'),
(3, 'Sales'),
(4, 'Finance');

INSERT INTO jobs VALUES
(1, 'HR Executive'),
(2, 'Software Engineer'),
(3, 'Sales Executive'),
(4, 'Accountant');

INSERT INTO employees VALUES
(101, 'Ravi',  'Male',   '2019-06-10', 2, 2, 'No'),
(102, 'Anita', 'Female', '2020-03-15', 1, 1, 'Yes'),
(103, 'Kiran', 'Male',   '2018-11-20', 3, 3, 'No'),
(104, 'Sneha', 'Female', '2021-01-05', 2, 2, 'Yes'),
(105, 'Arjun', 'Male',   '2017-08-12', 4, 4, 'No'),
(106, 'Pooja', 'Female', '2022-07-18', 3, 3, 'No'),
(107, 'Rahul', 'Male',   '2016-02-25', 2, 2, 'No'),
(108, 'Neha',  'Female', '2023-04-10', 1, 1, 'Yes');

INSERT INTO salaries VALUES
(101, 60000),
(102, 40000),
(103, 50000),
(104, 65000),
(105, 70000),
(106, 48000),
(107, 80000),
(108, 35000);

INSERT INTO performance_reviews VALUES
(101, 4, '2023-12-01'),
(102, 3, '2023-12-01'),
(103, 5, '2023-12-01'),
(104, 2, '2023-12-01'),
(105, 4, '2023-12-01'),
(106, 4, '2023-12-01'),
(107, 5, '2023-12-01'),
(108, 2, '2023-12-01');

		-- Arttition Percentage --
SELECT 
    (SUM(CASE WHEN attrition = 'Yes' THEN 1 ELSE 0 END) * 100.0 / COUNT(*)) 
    AS attrition_percentage
FROM employees;

		-- Years of Experiance (Tenure) --
SELECT 
    emp_name,
    TIMESTAMPDIFF(YEAR, hire_date, CURDATE()) AS years_of_experience
FROM employees;

		-- Department-wise Attrition --
SELECT 
    d.dept_name,
    COUNT(*) AS attrition_count
FROM employees e
JOIN departments d ON e.dept_id = d.dept_id
WHERE e.attrition = 'Yes'
GROUP BY d.dept_name;

		-- Salary vs Performance Analysis --
SELECT 
    e.emp_name,
    s.salary,
    p.performance_rating
FROM employees e
JOIN salaries s ON e.emp_id = s.emp_id
JOIN performance_reviews p ON e.emp_id = p.emp_id;

		-- High salary+Low Performance --
SELECT 
    e.emp_name,
    s.salary,
    p.performance_rating
FROM employees e
JOIN salaries s ON e.emp_id = s.emp_id
JOIN performance_reviews p ON e.emp_id = p.emp_id
WHERE p.performance_rating <= 2;

		-- Performance Labeling --
SELECT 
    e.emp_name,
    p.performance_rating,
    CASE
        WHEN p.performance_rating >= 4 THEN 'High Performer'
        WHEN p.performance_rating = 3 THEN 'Average Performer'
        ELSE 'Low Performer'
    END AS performance_category
FROM employees e
JOIN performance_reviews p ON e.emp_id = p.emp_id;

















