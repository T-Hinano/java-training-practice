-- 既存のテーブルを削除（子 → 親の順）
DROP TABLE IF EXISTS salaries;
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

-- 部署
CREATE TABLE departments (
  dept_id   INT PRIMARY KEY,
  dept_name VARCHAR(50) NOT NULL
);

-- 社員
CREATE TABLE employees (
  emp_id   INT PRIMARY KEY,
  emp_name VARCHAR(50) NOT NULL,
  age      INT,
  dept_id  INT,
  FOREIGN KEY (dept_id) REFERENCES departments (dept_id)
);

-- 給与（社員 1 人につき 1 件）
CREATE TABLE salaries (
  emp_id INT PRIMARY KEY,
  salary INT NOT NULL,
  FOREIGN KEY (emp_id) REFERENCES employees (emp_id)
);

INSERT INTO departments (dept_id, dept_name) VALUES
  (100, '人事部'),
  (200, '開発部'),
  (300, '営業部'),
  (400, '総務部');   -- 社員が 1 人もいない部署

INSERT INTO employees (emp_id, emp_name, age, dept_id) VALUES
  (1, 'Alice',   25, 100),
  (2, 'Bob',     31, 200),
  (3, 'Charlie', 28, 200),
  (4, 'Dave',    45, 300),
  (5, 'Eve',     38, 300),
  (6, 'Frank',   22, 200);

-- Eve は給与が未登録（LEFT JOIN の確認用）
INSERT INTO salaries (emp_id, salary) VALUES
  (1, 300000),
  (2, 420000),
  (3, 350000),
  (4, 500000),
  (6, 280000);

--1. 平均年齢が 30 以上 の部署の、部署 ID と平均年齢を取得する
-- 結果: 1件 300 → 41.5
SELECT dept_id, AVG(age) AS avg_age
FROM employees
GROUP BY dept_id
HAVING AVG(age) >= 30;

--2. 部署ごとの 合計給与と平均給与の両方 を、1 つの SELECT で取得する
-- 結果: 3件
-- 100 → 人事部 → 300,000 → 300,000
-- 200 → 開発部 → 1,050,000 → 350,000
-- 300 → 営業部 → 500,000 → 500,000
SELECT d.dept_id, d.dept_name, SUM(s.salary) AS total_salary, AVG(s.salary) as avg_salary
FROM employees e
JOIN salaries s ON e.emp_id = s.emp_id
JOIN departments d on e.dept_id = d.dept_id
GROUP BY d.dept_id
ORDER BY d.dept_id;

--3. 給与が未登録の社員 だけを取得する
-- 結果: 1件 5 → Eve → 営業部 → NULL
SELECT e.emp_id, e.emp_name, d.dept_name, s.salary
FROM employees e
JOIN departments d   ON e.dept_id = d.dept_id
LEFT JOIN salaries s ON e.emp_id  = s.emp_id
WHERE s.salary is NULL
ORDER BY e.emp_id;

--4. 社員が 1 人もいない部署 だけを取得する
-- 結果: 1件 400 → 総務部
SELECT d.dept_id, d.dept_name
FROM departments d
LEFT JOIN employees e ON e.dept_id = d.dept_id
WHERE e.emp_id IS NULL
ORDER BY d.dept_id;

--5. 全社員の平均給与を上回る社員を取得する
-- 結果: 2件（Bob、Dave）
SELECT e.emp_id, e.emp_name, s.salary
FROM employees e
JOIN salaries s on e.emp_id = s.emp_id
WHERE s.salary > (SELECT AVG(salary) AS avg_salary FROM salaries);

--6. 開発部の社員の給与を5%増額する
-- 結果: 3件更新
UPDATE salaries
SET salary = salary * 1.05
WHERE emp_id in (
  SELECT emp_id
  FROM employees
  WHERE dept_id = (
    SELECT dept_id
    FROM departments
    WHERE dept_name = '開発部'
  )
);

-- 開発部の社員の給与を5%増額する 確認用SELECT
-- 開発部の社員の給与を確認する
-- 結果: 3件
-- 2 → 441000
-- 3 → 367500
-- 6 → 294000
SELECT e.emp_id, s.salary
FROM employees e
JOIN salaries s on e.emp_id = s.emp_id
WHERE e.dept_id = (
  SELECT dept_id
  FROM departments
  WHERE dept_name = '開発部'
);