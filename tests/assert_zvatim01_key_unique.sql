-- ADSO key must be unique
select ac_doc_no, ac_doc_ln, comp_code, count(*) as n
from {{ ref('zvatim01') }}
group by 1, 2, 3
having count(*) > 1
