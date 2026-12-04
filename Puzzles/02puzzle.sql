use puzzles;

CREATE TABLE employees (
    employee_id INT PRIMARY KEY,
    manager_id INT NULL,
    job_title VARCHAR(100) NOT NULL,
    CONSTRAINT fk_employee_manager
        FOREIGN KEY (manager_id)
        REFERENCES employees(employee_id)
);

INSERT INTO employees (employee_id, manager_id, job_title) VALUES
(1001, NULL, 'CEO'),
(2002, 1001, 'Director'),
(3003, 1001, 'Office Manager'),
(4004, 2002, 'Engineer'),
(5005, 2002, 'Engineer'),
(6006, 2002, 'Engineer');


-- CTE (Common Table Expression)
with recursive cte_hierarchycal_employees as (
-- setting the starting point
	select 
		e.employee_id,
		e.manager_id,
		e.job_title,
		0 as depth
	from employees e
	where manager_id is null

	union all
	
	select 
		e.employee_id,
		e.manager_id,
		e.job_title,
		he.depth + 1
	from employees e 
	join cte_hierarchycal_employees he
		on e.manager_id = he.employee_id
)
select * from cte_hierarchycal_employees 


