{{ config(severity='warn') }}
-- BW moves ZSTAT_GES into CHAR(10) and silently cuts the rest; flag the rows where that happens
select record_no, material_raw, stat_ges_raw, length(trim(stat_ges_raw)) as raw_length
from {{ ref('brz_sap_0material') }}
where length(trim(stat_ges_raw)) > {{ var('len_stat_ges') }}
