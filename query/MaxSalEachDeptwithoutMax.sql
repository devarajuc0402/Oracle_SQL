
select dept_id, max(salary)
from employee
group by dept_id
order by max(salary) desc
fetch next 1 rows only;


select *
from employee e1
where not exists (
    select 1
    from employee e2
    where e1.dept_id = e2.dept_id and
        e1.salary < e2.salary
);


select max(salary)
from employee
where dept_id = 13;


select *
from employee
where salary > all (
    select salary
    from employee
    where dept_id = 13
);
