
select *
from employee
where dept_id in (
    select dept_id
    from employee
    group by dept_id
    having count(*) >= 3
);

select dept_id, count(*) as emp_count
from employee
group by dept_id
having count(*) >= 3;
