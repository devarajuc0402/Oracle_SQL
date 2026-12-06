
select dept_id, avg(salary)
from employee e
group by dept_id
order by avg(salary) desc
fetch next 1 rows only;
