
select e.dept_id, max(e.salary)
from employee e
where e.salary < (
    select max(e2.salary)
    from employee e2
    where e.dept_id = e2.dept_id
)
group by dept_id;


select *
from employee
where salary in (
    select max(e.salary)
    from employee e
    where e.salary < (
        select max(e2.salary)
        from employee e2
        where e.dept_id = e2.dept_id
    )
    group by dept_id);



