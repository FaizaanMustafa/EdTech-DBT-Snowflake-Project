with course as (
    select * from {{source('snowflake_source','course_data')}}
),
final as(

    select *,
        case when credits = 4 then 'Advanced' else 'Begineer' end as level_of_course,
        case when current_date() BETWEEN TO_DATE(start_date, 'DD/MM/YY') AND TO_DATE(end_date, 'DD/MM/YY') then 'Active' else 'In-active' 
        end as active_flag,
        datediff('days',to_date(start_date,'DD/MM/YY'),to_date(end_date,'DD/MM/YY')) as days_passed    
    from course
)

select * from final