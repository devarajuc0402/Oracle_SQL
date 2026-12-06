
SELECT dept_id,
       AVG(salary) AS avg_salary
FROM employee
GROUP BY dept_id
HAVING AVG(salary) > 60000;


select *
from employee
where salary > (
    select avg(salary)
    from employee
);


select salary
from employee
group by salary
having salary > (
    select avg(salary)
    from employee
);

