select * from {{ ref('zvatim01') }}
where date0 is not null and day(date0) <> 1
