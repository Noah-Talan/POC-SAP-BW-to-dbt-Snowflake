select * from {{ ref('ZVAITM') }}
where date0 is not null and day(date0) <> 1
