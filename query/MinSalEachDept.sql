
select * 
from employee e1
where salary in (
    select min(salary)
    from employee e
    where e1.dept_id = e.dept_id
);

select * 
from employee e1
where salary in (
    select min(salary)
    from employee e
    group by dept_id
);

