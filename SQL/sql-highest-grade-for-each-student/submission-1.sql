-- Write your query below
select distinct e1.student_id,min(e1.exam_id) as exam_id,e1.score
from exam_results e1
join (
    select student_id,max(score) as maxx
    from exam_results
    group by student_id
)as e2
on e1.student_id=e2.student_id
and e1.score=e2.maxx
group by e1.student_id,e1.score
order by e1.student_id;