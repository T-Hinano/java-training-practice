-- 前のページまでに作ったテーブルを削除（子 → 親の順）
DROP TABLE IF EXISTS employees;
DROP TABLE IF EXISTS departments;

-- 部署テーブル
CREATE TABLE departments (
  dept_id   INT PRIMARY KEY,
  dept_name VARCHAR(50) NOT NULL
);

-- 社員テーブル
CREATE TABLE employees (
  emp_id   INT PRIMARY KEY,
  emp_name VARCHAR(50) NOT NULL,
  age      INT,
  dept_id  INT,
  FOREIGN KEY (dept_id) REFERENCES departments (dept_id)
);

-- 部署を登録
INSERT INTO departments (dept_id, dept_name) VALUES
  (100, '営業部'),
  (200, '事業推進部'),
  (300, '管理部');

-- 社員を登録
INSERT INTO employees (emp_id, emp_name, age, dept_id) VALUES
  (1, '山田', 25, 100),
  (2, '荒木', 30, 100),
  (3, '渡辺', 28, 200),
  (4, '河野', 22, 200),
  (5, '木下', 35, 200);

-- 全社員の一覧
SELECT * FROM employees;
-- 結果: 5 件

-- 年齢で絞り込んだ一覧（30歳以上,荒木、木下）
SELECT emp_id, emp_name, age
FROM employees
WHERE age >= 30;
-- 結果: 2 件

-- 部署 ID で絞り込んだ一覧（事業推進部：渡辺、河野、木下）
SELECT emp_id, emp_name, dept_id
FROM employees
WHERE dept_id = 200;
-- 結果: 3 件

-- 河野 の年齢と部署を変更（事業推進部 → 営業部）
UPDATE employees
SET age = 23, dept_id = 100
WHERE emp_id = 4;

-- 社員を1人削除（山田）
DELETE FROM employees
WHERE emp_id = 1;

-- 社員がいない部署を削除
DELETE FROM departments
WHERE dept_id = 300;
-- 結果: 参照している社員がいないため削除成功

-- 社員がいる部署を削除しようとする(エラーになる)
DELETE FROM departments
WHERE dept_id = 100;
-- 結果: 荒木と河野が所属しているため、外部キー制約違反で削除失敗