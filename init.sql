-- OnePAM Playground -- MySQL sample data
-- Loaded automatically on first container start via /docker-entrypoint-initdb.d/

USE playground;

CREATE TABLE departments (
    id   INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    code VARCHAR(10)  NOT NULL UNIQUE
);

INSERT INTO departments (name, code) VALUES
    ('Engineering',      'ENG'),
    ('Product',          'PRD'),
    ('Design',           'DSN'),
    ('Sales',            'SLS'),
    ('Human Resources',  'HR');

CREATE TABLE employees (
    id            INT AUTO_INCREMENT PRIMARY KEY,
    first_name    VARCHAR(50)  NOT NULL,
    last_name     VARCHAR(50)  NOT NULL,
    email         VARCHAR(120) NOT NULL UNIQUE,
    department_id INT          NOT NULL,
    role          VARCHAR(60)  NOT NULL,
    hired_at      DATE         NOT NULL DEFAULT (CURRENT_DATE),
    FOREIGN KEY (department_id) REFERENCES departments(id)
);

INSERT INTO employees (first_name, last_name, email, department_id, role, hired_at) VALUES
    ('Alice',   'Martin',   'alice.martin@example.com',   1, 'Backend Engineer',    '2023-01-15'),
    ('Bob',     'Chen',     'bob.chen@example.com',       1, 'Frontend Engineer',   '2023-03-22'),
    ('Carol',   'Dupont',   'carol.dupont@example.com',   2, 'Product Manager',     '2022-11-01'),
    ('David',   'Smith',    'david.smith@example.com',    3, 'UX Designer',         '2023-06-10'),
    ('Eve',     'Johnson',  'eve.johnson@example.com',    4, 'Account Executive',   '2024-01-08'),
    ('Frank',   'Lee',      'frank.lee@example.com',      1, 'SRE',                 '2022-07-19'),
    ('Grace',   'Kim',      'grace.kim@example.com',      5, 'HR Business Partner', '2023-09-14'),
    ('Hank',    'Muller',   'hank.muller@example.com',    2, 'Data Analyst',        '2024-02-28'),
    ('Ivy',     'Garcia',   'ivy.garcia@example.com',     1, 'Security Engineer',   '2023-05-03'),
    ('Jack',    'Williams', 'jack.williams@example.com',  4, 'Sales Engineer',      '2024-04-17');

CREATE VIEW team_directory AS
SELECT e.id,
       CONCAT(e.first_name, ' ', e.last_name) AS full_name,
       e.email,
       d.name AS department,
       e.role,
       e.hired_at
FROM employees e
JOIN departments d ON d.id = e.department_id
ORDER BY d.name, e.last_name;
