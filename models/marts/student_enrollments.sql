with students as (
    select * from {{ref('stg_students')}}
),
enrolments as (
    select * from {{ref('stg_enrolments')}}
),
courses as (
    select * from {{ref('stg_course')}}
),

final as(
    select e.enrollment_id,e.student_id,e.course_id,s.first_name,s.last_name,s.email,s.date_of_birth,s.gender,c.course_name,c.instructor_name,c.credits,c.level_of_course,c.active_flag,c.days_passed,e.enrollment_date from enrolments e
    left join students s
    on e.student_id = s.student_id
    left join courses c 
    on e.course_id = c.course_id
)

select * from final
