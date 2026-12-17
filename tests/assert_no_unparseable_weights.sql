-- Fails when a raw net weight is filled but could not be converted to a number
select b.record_no, b.material_raw, b.net_wght_raw
from {{ ref('bronze_ZMATERIAL') }} b
join {{ ref('silver_ZMATERIAL') }} s on s.record_no = b.record_no
where nullif(trim(b.net_wght_raw), '') is not null and s.net_weight is null
