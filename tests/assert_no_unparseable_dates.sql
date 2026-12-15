-- Fails when a non-initial raw date could not be converted from dd.mm.yyyy
select b.record_no, b.material_raw, b.created_on_raw, b.changed_on_raw
from {{ ref('brz_sap_0material') }} b
join {{ ref('slv_sap_material') }} s on s.record_no = b.record_no
where (s.created_on is null and not regexp_like(coalesce(trim(b.created_on_raw), ''), '[0 .]*'))
   or (s.changed_on is null and not regexp_like(coalesce(trim(b.changed_on_raw), ''), '[0 .]*'))
