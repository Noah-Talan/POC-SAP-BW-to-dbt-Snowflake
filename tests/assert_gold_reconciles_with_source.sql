-- Completeness: every raw 0MATERIAL row must end up in ZMATERIAL (no duplicate keys expected after ALPHA)
with src as (select count(*) as n from {{ source('sap_bw_raw', 'material_0material') }}),
     tgt as (select count(*) as n from {{ ref('zmaterial') }})
select src.n as source_rows, tgt.n as target_rows
from src cross join tgt
where src.n <> tgt.n
