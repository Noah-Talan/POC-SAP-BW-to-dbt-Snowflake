-- Completeness: every raw 0MATERIAL row must end up in ZMATERIAL (no duplicate keys expected after ALPHA)
with src as (select count(*) as n from {{ source('sap_bw', 'ZMATERIAL') }}),
     tgt as (select count(*) as n from {{ ref('ZMATERIAL') }})
select src.n as source_rows, tgt.n as target_rows
from src cross join tgt
where src.n <> tgt.n
