-- Fails when a raw net weight is filled but could not be converted to a number
select b.record_no, b.material_raw, b.net_wght_raw
from {{ ref('brz_sap_0material') }} b
join {{ ref('slv_sap_material') }} s on s.record_no = b.record_no
where nullif(trim(b.net_wght_raw), '') is not null and s.net_weight is null
