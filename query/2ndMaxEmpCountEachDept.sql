
select dept_id, count(*)
from employee
group by dept_id
order by count(*) desc
offset 1 rows
fetch next 1 rows only;
