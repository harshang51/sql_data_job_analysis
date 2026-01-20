COPY public.employee_data
FROM 'C:\Program Files\PostgreSQL\18\data/employee_data.csv'
WITH (FORMAT csv, HEADER true);


SELECT * FROM information_schema.tables
WHERE table_name = 'employee_data';
